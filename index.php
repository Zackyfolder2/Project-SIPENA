<?php
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/config/koneksi.php';

$judul_halaman = 'Beranda SIPENA';
$result = mysqli_query($koneksi, "SELECT id_kategori, nama_kategori, deskripsi FROM kategori_surat WHERE status='aktif' ORDER BY id_kategori LIMIT 10");
require_once __DIR__ . '/includes/header.php';
?>
<section class="beranda-hero">
    <h1>Selamat Datang di SIPENA</h1>
    <p>Sistem Informasi Pengelolaan Administrasi Surat sekolah. Ajukan kebutuhan surat dengan lebih mudah dan pantau prosesnya secara online.</p>
    <a class="tombol-utama" href="<?= e(BASE_URL); ?>/pemohon/kategori_surat.php">Lihat Kategori Surat</a>
    <a class="tombol-sekunder" href="<?= e(BASE_URL); ?>/auth/login.php">Login</a>
</section>
<section class="bagian-beranda">
    <h2>Layanan Surat</h2>
    <p>Pilih kategori surat yang sesuai dengan kebutuhan Anda.</p>
    <div class="grid-kategori">
        <?php while ($kategori = mysqli_fetch_assoc($result)): ?>
            <article class="kartu-kategori">
                <h3><?= e($kategori['nama_kategori']); ?></h3>
                <p><?= e($kategori['deskripsi'] ?? 'Layanan pengajuan surat sekolah.'); ?></p>
                <a href="<?= e(BASE_URL); ?>/pemohon/kategori_surat.php">Lihat layanan</a>
            </article>
        <?php endwhile; ?>
    </div>
</section>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
