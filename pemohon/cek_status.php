<?php
require_once __DIR__ . '/../includes/auth_check.php';
wajibRole('pemohon');
require_once __DIR__ . '/../config/koneksi.php';

$idUser = (int)$_SESSION['id_user'];
$stmt = mysqli_prepare($koneksi, "SELECT p.id_permohonan,p.kode_permohonan,p.status,p.tanggal_pengajuan,k.nama_kategori
    FROM permohonan_surat p JOIN kategori_surat k ON k.id_kategori=p.id_kategori
    WHERE p.id_user=? ORDER BY p.tanggal_pengajuan DESC");
mysqli_stmt_bind_param($stmt, 'i', $idUser);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$judul_halaman = 'Status Pengajuan';
require_once __DIR__ . '/../includes/header.php';
?>
<section class="halaman-konten">
    <h1>Status Pengajuan Surat</h1>
    <?php if (isset($_GET['terkirim'])): ?><p class="pesan-sukses">Pengajuan berhasil dikirim.</p><?php endif; ?>
    <p><a class="tombol-utama" href="<?= e(BASE_URL); ?>/pemohon/kategori_surat.php">Ajukan Surat Baru</a></p>
    <div class="tabel-responsif"><table>
        <thead><tr><th>Kode Pengajuan</th><th>Kategori</th><th>Tanggal</th><th>Status</th></tr></thead>
        <tbody>
        <?php if (mysqli_num_rows($result) === 0): ?>
            <tr><td colspan="4">Anda belum memiliki pengajuan surat.</td></tr>
        <?php else: while ($row = mysqli_fetch_assoc($result)): ?>
            <tr>
                <td><?= e($row['kode_permohonan']); ?></td>
                <td><?= e($row['nama_kategori']); ?></td>
                <td><?= e($row['tanggal_pengajuan']); ?></td>
                <td><?= e(ucwords(str_replace('_', ' ', $row['status']))); ?></td>
            </tr>
        <?php endwhile; endif; ?>
        </tbody>
    </table></div>
</section>
<?php mysqli_stmt_close($stmt); require_once __DIR__ . '/../includes/footer.php'; ?>