<?php
require_once __DIR__ . '/../includes/auth_check.php';
wajibRole('pemohon');
require_once __DIR__ . '/../config/koneksi.php';

$idUser = (int)$_SESSION['id_user'];
$stmt = mysqli_prepare($koneksi, "SELECT COUNT(*) FROM permohonan_surat WHERE id_user=?");
mysqli_stmt_bind_param($stmt, 'i', $idUser);
mysqli_stmt_execute($stmt);
mysqli_stmt_bind_result($stmt, $totalPengajuan);
mysqli_stmt_fetch($stmt);
mysqli_stmt_close($stmt);

$stmt = mysqli_prepare($koneksi, "SELECT p.kode_permohonan, p.status, p.tanggal_pengajuan, k.nama_kategori
    FROM permohonan_surat p JOIN kategori_surat k ON k.id_kategori=p.id_kategori
    WHERE p.id_user=? ORDER BY p.tanggal_pengajuan DESC LIMIT 5");
mysqli_stmt_bind_param($stmt, 'i', $idUser);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

$judul_halaman = 'Dashboard Pemohon';
require_once __DIR__ . '/../includes/header.php';
?>
<section class="halaman-konten">
    <h1>Dashboard Pemohon</h1>
    <p>Selamat datang, <strong><?= e($_SESSION['nama'] ?? 'Pemohon'); ?></strong>.</p>
    <div class="ringkasan-box">
        <span>Total pengajuan surat</span>
        <strong><?= (int)$totalPengajuan; ?></strong>
    </div>
    <p>
        <a class="tombol-utama" href="<?= e(BASE_URL); ?>/pemohon/kategori_surat.php">Buat Pengajuan</a>
        <a class="tombol-sekunder" href="<?= e(BASE_URL); ?>/pemohon/cek_status.php">Lihat Semua Status</a>
    </p>
    <h2>Pengajuan Terbaru</h2>
    <div class="tabel-responsif"><table>
        <thead><tr><th>Kode</th><th>Kategori</th><th>Status</th><th>Tanggal</th></tr></thead>
        <tbody>
        <?php if (mysqli_num_rows($result) === 0): ?>
            <tr><td colspan="4">Belum ada pengajuan.</td></tr>
        <?php else: while ($row = mysqli_fetch_assoc($result)): ?>
            <tr>
                <td><?= e($row['kode_permohonan']); ?></td>
                <td><?= e($row['nama_kategori']); ?></td>
                <td><?= e(ucwords(str_replace('_', ' ', $row['status']))); ?></td>
                <td><?= e($row['tanggal_pengajuan']); ?></td>
            </tr>
        <?php endwhile; endif; ?>
        </tbody>
    </table></div>
</section>
<?php
mysqli_stmt_close($stmt);
require_once __DIR__ . '/../includes/footer.php';
?>
