<?php
require_once __DIR__ . '/../includes/functions.php';
require_once __DIR__ . '/../config/koneksi.php';

$idKategori = filter_input(INPUT_GET, 'id_kategori', FILTER_VALIDATE_INT);
if (!$idKategori || $idKategori < 1) {
    http_response_code(400);
    exit('Kategori surat tidak valid.');
}
$stmt = mysqli_prepare($koneksi, "SELECT nama_kategori FROM kategori_surat WHERE id_kategori=? AND status='aktif' LIMIT 1");
mysqli_stmt_bind_param($stmt, 'i', $idKategori);
mysqli_stmt_execute($stmt);
mysqli_stmt_bind_result($stmt, $namaKategori);
if (!mysqli_stmt_fetch($stmt)) {
    mysqli_stmt_close($stmt);
    http_response_code(404);
    exit('Kategori surat tidak ditemukan atau tidak aktif.');
}
mysqli_stmt_close($stmt);

$stmt = mysqli_prepare($koneksi, "SELECT id_field,nama_field,label_field,tipe_field,opsi,wajib
    FROM field_surat WHERE id_kategori=? ORDER BY urutan,id_field");
mysqli_stmt_bind_param($stmt, 'i', $idKategori);
mysqli_stmt_execute($stmt);
$fields = mysqli_stmt_get_result($stmt);

if (empty($_SESSION['csrf_pengajuan'])) {
    $_SESSION['csrf_pengajuan'] = bin2hex(random_bytes(32));
}
$judul_halaman = 'Form Pengajuan Surat';
require_once __DIR__ . '/../includes/header.php';
?>
<section class="halaman-konten">
    <h1>Formulir Pengajuan</h1>
    <h2><?= e($namaKategori); ?></h2>
    <?php if (!isset($_SESSION['id_user'])): ?>
        <p class="pesan-info">Anda dapat mengisi formulir setelah login sebagai Pemohon.</p>
        <p><a class="tombol-utama" href="<?= e(BASE_URL); ?>/auth/login.php">Login Pemohon</a></p>
    <?php else: ?>
    <form class="form-sipena" action="<?= e(BASE_URL); ?>/pemohon/proses_pengajuan.php" method="post" enctype="multipart/form-data">
        <input type="hidden" name="csrf_token" value="<?= e($_SESSION['csrf_pengajuan']); ?>">
        <input type="hidden" name="id_kategori" value="<?= (int)$idKategori; ?>">
        <?php if (mysqli_num_rows($fields) === 0): ?>
            <p class="pesan-info">Formulir kategori ini belum dikonfigurasi. Hubungi petugas TU.</p>
        <?php else: while ($field = mysqli_fetch_assoc($fields)):
            $idField = (int)$field['id_field'];
            $name = 'field[' . $idField . ']';
            $required = ((int)$field['wajib'] === 1) ? 'required' : '';
            $type = in_array($field['tipe_field'], ['text','date','number'], true) ? $field['tipe_field'] : 'text';
        ?>
        <div class="form-grup">
            <label for="field_<?= $idField; ?>"><?= e($field['label_field']); ?><?= $required ? ' *' : ''; ?></label>
            <?php if ($field['tipe_field'] === 'textarea'): ?>
                <textarea id="field_<?= $idField; ?>" name="<?= e($name); ?>" <?= $required; ?>></textarea>
            <?php elseif ($field['tipe_field'] === 'select'): ?>
                <select id="field_<?= $idField; ?>" name="<?= e($name); ?>" <?= $required; ?>>
                    <option value="">-- Pilih --</option>
                    <?php foreach (preg_split('/\r\n|\r|\n|,/', (string)$field['opsi']) as $option):
                        $option = trim($option); if ($option === '') continue; ?>
                        <option value="<?= e($option); ?>"><?= e($option); ?></option>
                    <?php endforeach; ?>
                </select>
            <?php elseif ($field['tipe_field'] === 'file'): ?>
                <input id="field_<?= $idField; ?>" type="file" name="field_file[<?= $idField; ?>]" accept=".pdf,.jpg,.jpeg,.png" <?= $required; ?>>
            <?php else: ?>
                <input id="field_<?= $idField; ?>" type="<?= e($type); ?>" name="<?= e($name); ?>" <?= $required; ?>>
            <?php endif; ?>
        </div>
        <?php endwhile; endif; ?>
        <div class="form-grup">
            <label for="lampiran">Lampiran tambahan (PDF/JPG/PNG, maksimal 2 MB per file)</label>
            <input type="file" id="lampiran" name="lampiran[]" accept=".pdf,.jpg,.jpeg,.png" multiple>
        </div>
        <button class="tombol-utama" type="submit" <?= (mysqli_num_rows($fields) === 0) ? 'disabled' : ''; ?>>Kirim Pengajuan</button>
    </form>
    <?php endif; ?>
</section>
<?php
mysqli_stmt_close($stmt);
require_once __DIR__ . '/../includes/footer.php';
?>