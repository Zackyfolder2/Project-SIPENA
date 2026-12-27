<?php
require_once __DIR__ . '/includes/auth_check.php';
wajibLogin();
require_once __DIR__ . '/config/koneksi.php';

$idUser = (int)$_SESSION['id_user'];
$pesan = '';
$jenisPesan = 'info';

$stmt = mysqli_prepare($koneksi, "SELECT nama,email,no_telepon FROM users WHERE id_user=? LIMIT 1");
mysqli_stmt_bind_param($stmt, 'i', $idUser);
mysqli_stmt_execute($stmt);
mysqli_stmt_bind_result($stmt, $namaDb, $emailDb, $teleponDb);
if (!mysqli_stmt_fetch($stmt)) { mysqli_stmt_close($stmt); exit('Data pengguna tidak ditemukan.'); }
mysqli_stmt_close($stmt);

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nama = trim((string)($_POST['nama'] ?? ''));
    $email = trim((string)($_POST['email'] ?? ''));
    $telepon = trim((string)($_POST['no_telepon'] ?? ''));
    $passwordLama = (string)($_POST['password_lama'] ?? '');
    $passwordBaru = (string)($_POST['password_baru'] ?? '');
    $konfirmasi = (string)($_POST['konfirmasi_password'] ?? '');

    if ($nama === '' || mb_strlen($nama) > 35) {
        $pesan = 'Nama wajib diisi dan maksimal 35 karakter.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 50) {
        $pesan = 'Format email tidak valid atau terlalu panjang.';
    } elseif (strlen($telepon) > 15) {
        $pesan = 'Nomor telepon maksimal 15 karakter.';
    } elseif ($passwordBaru !== '' && (strlen($passwordBaru) < 8 || $passwordBaru !== $konfirmasi)) {
        $pesan = 'Password baru minimal 8 karakter dan konfirmasi harus sama.';
    } else {
        try {
            mysqli_begin_transaction($koneksi);
            if ($passwordBaru !== '') {
                $check = mysqli_prepare($koneksi, "SELECT password FROM users WHERE id_user=?");
                mysqli_stmt_bind_param($check, 'i', $idUser);
                mysqli_stmt_execute($check);
                mysqli_stmt_bind_result($check, $hashDb);
                mysqli_stmt_fetch($check);
                mysqli_stmt_close($check);
                $info = password_get_info((string)$hashDb);
                $isHash = isset($info['algo']) && $info['algo'] !== null && $info['algo'] !== 0;
                $valid = $isHash ? password_verify($passwordLama, (string)$hashDb) : hash_equals((string)$hashDb, $passwordLama);
                if (!$valid) throw new RuntimeException('Password lama tidak sesuai.');
                $hashBaru = password_hash($passwordBaru, PASSWORD_DEFAULT);
                $update = mysqli_prepare($koneksi, "UPDATE users SET nama=?,email=?,no_telepon=?,password=? WHERE id_user=?");
                mysqli_stmt_bind_param($update, 'ssssi', $nama, $email, $telepon, $hashBaru, $idUser);
            } else {
                $update = mysqli_prepare($koneksi, "UPDATE users SET nama=?,email=?,no_telepon=? WHERE id_user=?");
                mysqli_stmt_bind_param($update, 'sssi', $nama, $email, $telepon, $idUser);
            }
            mysqli_stmt_execute($update);
            mysqli_stmt_close($update);
            mysqli_commit($koneksi);
            $_SESSION['nama'] = $nama;
            $_SESSION['email'] = $email;
            $namaDb = $nama; $emailDb = $email; $teleponDb = $telepon;
            $pesan = 'Profil berhasil diperbarui.';
            $jenisPesan = 'success';
        } catch (Throwable $e) {
            mysqli_rollback($koneksi);
            $pesan = ($e instanceof RuntimeException) ? $e->getMessage() : 'Gagal menyimpan profil. Pastikan email belum digunakan dan kolom password sudah VARCHAR(255).';
            $jenisPesan = 'error';
        }
    }
}

$judul_halaman = 'Profil Saya';
require_once __DIR__ . '/includes/header.php';
?>
<section class="halaman-konten">
    <h1>Profil Saya</h1>
    <?php if ($pesan !== ''): ?><p class="pesan-<?= e($jenisPesan); ?>" role="status"><?= e($pesan); ?></p><?php endif; ?>
    <form class="form-sipena" method="post" action="<?= e(BASE_URL); ?>/profil.php">
        <div class="form-grup">
            <label for="nama">Nama</label>
            <input id="nama" name="nama" maxlength="35" required value="<?= e($namaDb); ?>">
        </div>
        <div class="form-grup">
            <label for="email">Email</label>
            <input id="email" type="email" name="email" maxlength="50" required value="<?= e($emailDb); ?>">
        </div>
        <div class="form-grup">
            <label for="no_telepon">Nomor telepon</label>
            <input id="no_telepon" name="no_telepon" maxlength="15" value="<?= e($teleponDb ?? ''); ?>">
        </div>
        <hr>
        <h2>Ubah Password (opsional)</h2>
        <div class="form-grup">
            <label for="password_lama">Password lama</label>
            <input id="password_lama" type="password" name="password_lama" autocomplete="current-password">
        </div>
        <div class="form-grup">
            <label for="password_baru">Password baru</label>
            <input id="password_baru" type="password" name="password_baru" minlength="8" autocomplete="new-password">
        </div>
        <div class="form-grup">
            <label for="konfirmasi_password">Konfirmasi password baru</label>
            <input id="konfirmasi_password" type="password" name="konfirmasi_password" minlength="8" autocomplete="new-password">
        </div>
        <button class="tombol-utama" type="submit">Simpan Perubahan</button>
    </form>
</section>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
