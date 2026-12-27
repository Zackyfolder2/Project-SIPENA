<?php
require_once __DIR__ . '/../includes/functions.php';
require_once __DIR__ . '/../config/koneksi.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ' . BASE_URL . '/pemohon/kategori_surat.php');
    exit;
}
wajibRole('pemohon');

$token = $_POST['csrf_token'] ?? '';
if (!is_string($token) || empty($_SESSION['csrf_pengajuan']) || !hash_equals($_SESSION['csrf_pengajuan'], $token)) {
    exit('Formulir kedaluwarsa. Silakan ulangi pengajuan.');
}
$idKategori = filter_input(INPUT_POST, 'id_kategori', FILTER_VALIDATE_INT);
if (!$idKategori || $idKategori < 1) exit('Kategori tidak valid.');

$cek = mysqli_prepare($koneksi, "SELECT id_kategori FROM kategori_surat WHERE id_kategori=? AND status='aktif'");
mysqli_stmt_bind_param($cek, 'i', $idKategori);
mysqli_stmt_execute($cek);
mysqli_stmt_store_result($cek);
if (mysqli_stmt_num_rows($cek) !== 1) { mysqli_stmt_close($cek); exit('Kategori tidak tersedia.'); }
mysqli_stmt_close($cek);

$fieldStmt = mysqli_prepare($koneksi, "SELECT id_field, nama_field, tipe_field, wajib FROM field_surat WHERE id_kategori=?");
mysqli_stmt_bind_param($fieldStmt, 'i', $idKategori);
mysqli_stmt_execute($fieldStmt);
$fieldResult = mysqli_stmt_get_result($fieldStmt);
$allowed = [];
while ($f = mysqli_fetch_assoc($fieldResult)) $allowed[(int)$f['id_field']] = $f;
mysqli_stmt_close($fieldStmt);
if (!$allowed) exit('Field formulir kategori ini belum tersedia.');

$values = $_POST['field'] ?? [];
if (!is_array($values)) exit('Data formulir tidak valid.');
foreach ($allowed as $fid => $f) {
    if ($f['tipe_field'] === 'file') continue;
    $value = trim((string)($values[$fid] ?? ''));
    if ((int)$f['wajib'] === 1 && $value === '') exit('Field wajib belum diisi: ' . e($f['nama_field']));
    if (mb_strlen($value) > 5000) exit('Ada isian yang terlalu panjang.');
}
$uid = (int)$_SESSION['id_user'];
$kode = 'SPN-' . date('YmdHis') . '-' . random_int(100, 999);

mysqli_begin_transaction($koneksi);
try {
    $insert = mysqli_prepare($koneksi, "INSERT INTO permohonan_surat (kode_permohonan,id_user,id_kategori,status) VALUES (?,?,?,'diajukan')");
    mysqli_stmt_bind_param($insert, 'sii', $kode, $uid, $idKategori);
    mysqli_stmt_execute($insert);
    $idPermohonan = mysqli_insert_id($koneksi);
    mysqli_stmt_close($insert);

    $detail = mysqli_prepare($koneksi, "INSERT INTO detail_permohonan (id_permohonan,id_field,nilai) VALUES (?,?,?)");
    foreach ($allowed as $fid => $f) {
        if ($f['tipe_field'] === 'file') continue;
        $value = trim((string)($values[$fid] ?? ''));
        if ($value === '') continue;
        mysqli_stmt_bind_param($detail, 'iis', $idPermohonan, $fid, $value);
        mysqli_stmt_execute($detail);
    }
    mysqli_stmt_close($detail);

    $uploadDir = dirname(__DIR__) . '/uploads/';
    if (!is_dir($uploadDir) && !mkdir($uploadDir, 0755, true)) throw new RuntimeException('Folder upload gagal dibuat.');
    $allowedExt = ['pdf','jpg','jpeg','png'];
    $files = $_FILES['lampiran'] ?? null;
    if ($files && is_array($files['name'])) {
        foreach ($files['name'] as $i => $originalName) {
            if ($originalName === '' || ($files['error'][$i] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) continue;
            if ($files['error'][$i] !== UPLOAD_ERR_OK) throw new RuntimeException('Upload lampiran gagal.');
            if ($files['size'][$i] > 2 * 1024 * 1024) throw new RuntimeException('Ukuran lampiran maksimal 2 MB.');
            $ext = strtolower(pathinfo($originalName, PATHINFO_EXTENSION));
            if (!in_array($ext, $allowedExt, true)) throw new RuntimeException('Format lampiran harus PDF, JPG, JPEG, atau PNG.');
            $newName = bin2hex(random_bytes(8)) . '.' . $ext;
            $relativePath = 'uploads/' . $newName; // maksimum 27 karakter, sesuai VARCHAR(35)
            if (!move_uploaded_file($files['tmp_name'][$i], $uploadDir . $newName)) throw new RuntimeException('Gagal menyimpan file lampiran.');
            $safeOriginal = substr(basename($originalName), 0, 20); // sesuai VARCHAR(20)
            $tipe = substr($ext, 0, 5);
            $lamp = mysqli_prepare($koneksi, "INSERT INTO lampiran (id_permohonan,nama_file,path_file,tipe_file) VALUES (?,?,?,?)");
            mysqli_stmt_bind_param($lamp, 'isss', $idPermohonan, $safeOriginal, $relativePath, $tipe);
            mysqli_stmt_execute($lamp);
            mysqli_stmt_close($lamp);
        }
    }

    $aktivitas = 'Pengajuan dibuat';
    $keterangan = 'Pemohon mengirim pengajuan surat';
    $riwayat = mysqli_prepare($koneksi, "INSERT INTO riwayat_permohonan (id_permohonan,id_user,aktivitas,status_sebelumnya,status_baru,keterangan) VALUES (?,?,?,NULL,'diajukan',?)");
    mysqli_stmt_bind_param($riwayat, 'iiss', $idPermohonan, $uid, $aktivitas, $keterangan);
    mysqli_stmt_execute($riwayat);
    mysqli_stmt_close($riwayat);

    mysqli_commit($koneksi);
    unset($_SESSION['csrf_pengajuan']);
    header('Location: ' . BASE_URL . '/pemohon/cek_status.php?terkirim=1');
    exit;
} catch (Throwable $e) {
    mysqli_rollback($koneksi);
    exit('Pengajuan gagal disimpan. Periksa kembali database dan file lampiran. Detail: ' . e($e->getMessage()));
}