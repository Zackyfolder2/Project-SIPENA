<?php
require_once __DIR__ . '/../config/koneksi.php';
require_once __DIR__ . '/../includes/functions.php';

$judul_halaman = 'Kategori Surat';
$sql = "SELECT id_kategori, nama_kategori, deskripsi
        FROM kategori_surat WHERE status='aktif' ORDER BY id_kategori";
$result = mysqli_query($koneksi, $sql);
require_once __DIR__ . '/../includes/header.php';
?>
<section class="halaman-konten">
    <h1>Pilih Kategori Surat</h1>
    <p>Berikut kategori surat yang tersedia untuk diajukan.</p>
    <?php if (mysqli_num_rows($result) === 0): ?>
        <p class="pesan-info">Belum ada kategori surat yang tersedia.</p>
    <?php else: ?>
        <div class="grid-kategori">
        <?php while ($row = mysqli_fetch_assoc($result)): ?>
            <article class="kartu-kategori">
                <span class="nomor-kategori">Kategori <?= (int)$row['id_kategori']; ?></span>
                <h2><?= e($row['nama_kategori']); ?></h2>
                <p><?= e($row['deskripsi'] ?? ''); ?></p>
                <a class="tombol-utama" href="<?= e(BASE_URL); ?>/pemohon/ajukan_surat.php?id_kategori=<?= (int)$row['id_kategori']; ?>">Ajukan surat</a>
            </article>
        <?php endwhile; ?>
        </div>
    <?php endif; ?>
</section>
<?php require_once __DIR__ . '/../includes/footer.php'; ?>
