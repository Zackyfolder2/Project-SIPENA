-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 21, 2026 at 03:43 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sipena`
--

-- --------------------------------------------------------

--
-- Table structure for table `arsip_surat_keluar`
--

CREATE TABLE `arsip_surat_keluar` (
  `id_arsip_keluar` int NOT NULL,
  `id_surat` int NOT NULL,
  `nomor_surat` varchar(40) NOT NULL,
  `perihal` varchar(100) NOT NULL,
  `tanggal_surat` date NOT NULL,
  `tujuan_surat` varchar(75) DEFAULT NULL,
  `file_surat` varchar(50) DEFAULT NULL,
  `tanggal_arsip` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `arsip_surat_masuk`
--

CREATE TABLE `arsip_surat_masuk` (
  `id_arsip_masuk` int NOT NULL,
  `nomor_surat` varchar(50) DEFAULT NULL,
  `pengirim` varchar(75) NOT NULL,
  `perihal` varchar(100) NOT NULL,
  `tanggal_surat` date DEFAULT NULL,
  `tanggal_diterima` date NOT NULL,
  `file_surat` varchar(50) DEFAULT NULL,
  `id_user` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detail_permohonan`
--

CREATE TABLE `detail_permohonan` (
  `id_detail` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `id_field` int NOT NULL,
  `nilai` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `field_surat`
--

CREATE TABLE `field_surat` (
  `id_field` int NOT NULL,
  `id_kategori` int NOT NULL,
  `nama_field` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `label_field` varchar(35) NOT NULL,
  `tipe_field` enum('text','textarea','date','number','file','select') DEFAULT 'text',
  `opsi` text,
  `wajib` tinyint(1) DEFAULT '1',
  `urutan` int DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori_surat`
--

CREATE TABLE `kategori_surat` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(150) NOT NULL,
  `deskripsi` text,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_surat`
--

INSERT INTO `kategori_surat` (`id_kategori`, `nama_kategori`, `deskripsi`, `status`) VALUES
(1, 'Pernyataan Mengundurkan Diri', 'Surat pernyataan pengunduran diri', 'aktif'),
(2, 'Berita Acara Kegiatan', 'Surat berita acara kegiatan', 'aktif'),
(3, 'Bersedia Menerima Guru', 'Surat kesediaan menerima guru', 'aktif'),
(4, 'Keterangan Aktif Belajar', 'Surat keterangan siswa aktif belajar', 'aktif'),
(5, 'Keterangan Dapodik', 'Surat keterangan terkait data Dapodik', 'aktif'),
(6, 'Menerima Siswa Pindahan', 'Surat keterangan menerima siswa pindahan', 'aktif'),
(7, 'Keterangan Pindah Sekolah', 'Surat keterangan pindah sekolah', 'aktif'),
(8, 'Tugas Kegiatan Dinas', 'Surat tugas kegiatan dinas', 'aktif'),
(9, 'Undangan Orang Tua Murid Baru', 'Surat undangan orang tua murid baru', 'aktif'),
(10, 'Undangan Rapat/Silaturahmi', 'Surat undangan rapat atau silaturahmi', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `lampiran`
--

CREATE TABLE `lampiran` (
  `id_lampiran` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `nama_file` varchar(20) NOT NULL,
  `path_file` varchar(35) NOT NULL,
  `tipe_file` varchar(5) DEFAULT NULL,
  `tanggal_upload` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int NOT NULL,
  `id_user` int NOT NULL,
  `id_permohonan` int DEFAULT NULL,
  `judul` varchar(50) NOT NULL,
  `pesan` varchar(150) NOT NULL,
  `status_baca` tinyint(1) DEFAULT '0',
  `tanggal_notifikasi` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pemeriksaan_surat`
--

CREATE TABLE `pemeriksaan_surat` (
  `id_pemeriksaan` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `id_operator` int NOT NULL,
  `tahap` enum('awal','akhir') NOT NULL,
  `hasil` enum('sesuai','perlu_perbaikan','ditolak') NOT NULL,
  `catatan` varchar(100) DEFAULT NULL,
  `tanggal_pemeriksaan` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_nomor_surat`
--

CREATE TABLE `pengaturan_nomor_surat` (
  `id_pengaturan_nomor` int NOT NULL,
  `kode_surat` varchar(15) NOT NULL,
  `format_nomor` varchar(45) NOT NULL,
  `nomor_terakhir` int DEFAULT '0',
  `tahun` year NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_sekolah`
--

CREATE TABLE `pengaturan_sekolah` (
  `id_pengaturan` int NOT NULL,
  `nama_sekolah` varchar(50) NOT NULL,
  `alamat` varchar(100) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `nama_kepala_sekolah` varchar(45) DEFAULT NULL,
  `nip_kepala_sekolah` varchar(20) DEFAULT NULL,
  `logo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permohonan_surat`
--

CREATE TABLE `permohonan_surat` (
  `id_permohonan` int NOT NULL,
  `kode_permohonan` varchar(30) NOT NULL,
  `id_user` int NOT NULL,
  `id_kategori` int NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'diajukan',
  `tanggal_pengajuan` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `persetujuan_surat`
--

CREATE TABLE `persetujuan_surat` (
  `id_persetujuan` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `id_tu` int NOT NULL,
  `hasil` enum('disetujui','ditolak','perlu_perbaikan') NOT NULL,
  `catatan` varchar(100) DEFAULT NULL,
  `tanggal_persetujuan` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `revisi_surat`
--

CREATE TABLE `revisi_surat` (
  `id_revisi` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `id_pemeriksaan` int DEFAULT NULL,
  `id_tu` int DEFAULT NULL,
  `catatan_revisi` varchar(150) NOT NULL,
  `tanggapan_perbaikan` varchar(150) DEFAULT NULL,
  `status_revisi` enum('menunggu','diperbaiki','selesai') DEFAULT 'menunggu',
  `tanggal_revisi` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_permohonan`
--

CREATE TABLE `riwayat_permohonan` (
  `id_riwayat` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `id_user` int DEFAULT NULL,
  `aktivitas` varchar(100) NOT NULL,
  `status_sebelumnya` enum('diajukan','diproses','disetujui','ditolak') DEFAULT NULL,
  `status_baru` enum('diajukan','diproses','disetujui','ditolak') DEFAULT NULL,
  `keterangan` varchar(100) DEFAULT NULL,
  `tanggal_aktivitas` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `serah_terima_surat`
--

CREATE TABLE `serah_terima_surat` (
  `id_serah_terima` int NOT NULL,
  `id_surat` int NOT NULL,
  `id_petugas` int NOT NULL,
  `nama_penerima` varchar(35) NOT NULL,
  `tanggal_penyerahan` datetime DEFAULT CURRENT_TIMESTAMP,
  `bukti_penyerahan` varchar(50) DEFAULT NULL,
  `keterangan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `surat_terbit`
--

CREATE TABLE `surat_terbit` (
  `id_surat` int NOT NULL,
  `id_permohonan` int NOT NULL,
  `nomor_surat` varchar(40) DEFAULT NULL,
  `perihal` varchar(100) DEFAULT NULL,
  `isi_surat` text,
  `file_surat` varchar(100) DEFAULT NULL,
  `tanggal_terbit` date DEFAULT NULL,
  `status_tanda_tangan` enum('belum','sudah') DEFAULT 'belum'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int NOT NULL,
  `nama` varchar(35) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `role` enum('pemohon','operator','tu') NOT NULL,
  `no_telepon` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `status` enum('aktif','nonaktif') DEFAULT 'aktif',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `arsip_surat_keluar`
--
ALTER TABLE `arsip_surat_keluar`
  ADD PRIMARY KEY (`id_arsip_keluar`),
  ADD UNIQUE KEY `id_surat` (`id_surat`);

--
-- Indexes for table `arsip_surat_masuk`
--
ALTER TABLE `arsip_surat_masuk`
  ADD PRIMARY KEY (`id_arsip_masuk`),
  ADD KEY `fk_arsip_masuk_user` (`id_user`);

--
-- Indexes for table `detail_permohonan`
--
ALTER TABLE `detail_permohonan`
  ADD PRIMARY KEY (`id_detail`),
  ADD UNIQUE KEY `unique_detail_field` (`id_permohonan`,`id_field`),
  ADD KEY `fk_detail_field` (`id_field`);

--
-- Indexes for table `field_surat`
--
ALTER TABLE `field_surat`
  ADD PRIMARY KEY (`id_field`),
  ADD KEY `fk_field_kategori` (`id_kategori`);

--
-- Indexes for table `kategori_surat`
--
ALTER TABLE `kategori_surat`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `lampiran`
--
ALTER TABLE `lampiran`
  ADD PRIMARY KEY (`id_lampiran`),
  ADD KEY `fk_lampiran_permohonan` (`id_permohonan`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `fk_notifikasi_user` (`id_user`),
  ADD KEY `fk_notifikasi_permohonan` (`id_permohonan`);

--
-- Indexes for table `pemeriksaan_surat`
--
ALTER TABLE `pemeriksaan_surat`
  ADD PRIMARY KEY (`id_pemeriksaan`),
  ADD KEY `fk_pemeriksaan_permohonan` (`id_permohonan`),
  ADD KEY `fk_pemeriksaan_operator` (`id_operator`);

--
-- Indexes for table `pengaturan_nomor_surat`
--
ALTER TABLE `pengaturan_nomor_surat`
  ADD PRIMARY KEY (`id_pengaturan_nomor`),
  ADD UNIQUE KEY `unique_kode_tahun` (`kode_surat`,`tahun`);

--
-- Indexes for table `pengaturan_sekolah`
--
ALTER TABLE `pengaturan_sekolah`
  ADD PRIMARY KEY (`id_pengaturan`);

--
-- Indexes for table `permohonan_surat`
--
ALTER TABLE `permohonan_surat`
  ADD PRIMARY KEY (`id_permohonan`),
  ADD UNIQUE KEY `kode_permohonan` (`kode_permohonan`),
  ADD KEY `fk_permohonan_user` (`id_user`),
  ADD KEY `fk_permohonan_kategori` (`id_kategori`);

--
-- Indexes for table `persetujuan_surat`
--
ALTER TABLE `persetujuan_surat`
  ADD PRIMARY KEY (`id_persetujuan`),
  ADD KEY `fk_persetujuan_permohonan` (`id_permohonan`),
  ADD KEY `fk_persetujuan_tu` (`id_tu`);

--
-- Indexes for table `revisi_surat`
--
ALTER TABLE `revisi_surat`
  ADD PRIMARY KEY (`id_revisi`),
  ADD KEY `fk_revisi_permohonan` (`id_permohonan`),
  ADD KEY `fk_revisi_pemeriksaan` (`id_pemeriksaan`),
  ADD KEY `fk_revisi_tu` (`id_tu`);

--
-- Indexes for table `riwayat_permohonan`
--
ALTER TABLE `riwayat_permohonan`
  ADD PRIMARY KEY (`id_riwayat`),
  ADD KEY `fk_riwayat_permohonan` (`id_permohonan`),
  ADD KEY `fk_riwayat_user` (`id_user`);

--
-- Indexes for table `serah_terima_surat`
--
ALTER TABLE `serah_terima_surat`
  ADD PRIMARY KEY (`id_serah_terima`),
  ADD UNIQUE KEY `id_surat` (`id_surat`),
  ADD KEY `fk_serah_petugas` (`id_petugas`);

--
-- Indexes for table `surat_terbit`
--
ALTER TABLE `surat_terbit`
  ADD PRIMARY KEY (`id_surat`),
  ADD UNIQUE KEY `id_permohonan` (`id_permohonan`),
  ADD UNIQUE KEY `nomor_surat` (`nomor_surat`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `arsip_surat_keluar`
--
ALTER TABLE `arsip_surat_keluar`
  MODIFY `id_arsip_keluar` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `arsip_surat_masuk`
--
ALTER TABLE `arsip_surat_masuk`
  MODIFY `id_arsip_masuk` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `detail_permohonan`
--
ALTER TABLE `detail_permohonan`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `field_surat`
--
ALTER TABLE `field_surat`
  MODIFY `id_field` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori_surat`
--
ALTER TABLE `kategori_surat`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `lampiran`
--
ALTER TABLE `lampiran`
  MODIFY `id_lampiran` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pemeriksaan_surat`
--
ALTER TABLE `pemeriksaan_surat`
  MODIFY `id_pemeriksaan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengaturan_nomor_surat`
--
ALTER TABLE `pengaturan_nomor_surat`
  MODIFY `id_pengaturan_nomor` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengaturan_sekolah`
--
ALTER TABLE `pengaturan_sekolah`
  MODIFY `id_pengaturan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permohonan_surat`
--
ALTER TABLE `permohonan_surat`
  MODIFY `id_permohonan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `persetujuan_surat`
--
ALTER TABLE `persetujuan_surat`
  MODIFY `id_persetujuan` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `revisi_surat`
--
ALTER TABLE `revisi_surat`
  MODIFY `id_revisi` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat_permohonan`
--
ALTER TABLE `riwayat_permohonan`
  MODIFY `id_riwayat` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `serah_terima_surat`
--
ALTER TABLE `serah_terima_surat`
  MODIFY `id_serah_terima` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `surat_terbit`
--
ALTER TABLE `surat_terbit`
  MODIFY `id_surat` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `arsip_surat_keluar`
--
ALTER TABLE `arsip_surat_keluar`
  ADD CONSTRAINT `fk_arsip_keluar_surat` FOREIGN KEY (`id_surat`) REFERENCES `surat_terbit` (`id_surat`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `arsip_surat_masuk`
--
ALTER TABLE `arsip_surat_masuk`
  ADD CONSTRAINT `fk_arsip_masuk_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `detail_permohonan`
--
ALTER TABLE `detail_permohonan`
  ADD CONSTRAINT `fk_detail_field` FOREIGN KEY (`id_field`) REFERENCES `field_surat` (`id_field`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `field_surat`
--
ALTER TABLE `field_surat`
  ADD CONSTRAINT `fk_field_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_surat` (`id_kategori`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lampiran`
--
ALTER TABLE `lampiran`
  ADD CONSTRAINT `fk_lampiran_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `fk_notifikasi_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_notifikasi_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pemeriksaan_surat`
--
ALTER TABLE `pemeriksaan_surat`
  ADD CONSTRAINT `fk_pemeriksaan_operator` FOREIGN KEY (`id_operator`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pemeriksaan_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `permohonan_surat`
--
ALTER TABLE `permohonan_surat`
  ADD CONSTRAINT `fk_permohonan_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_surat` (`id_kategori`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_permohonan_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `persetujuan_surat`
--
ALTER TABLE `persetujuan_surat`
  ADD CONSTRAINT `fk_persetujuan_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_persetujuan_tu` FOREIGN KEY (`id_tu`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `revisi_surat`
--
ALTER TABLE `revisi_surat`
  ADD CONSTRAINT `fk_revisi_pemeriksaan` FOREIGN KEY (`id_pemeriksaan`) REFERENCES `pemeriksaan_surat` (`id_pemeriksaan`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_revisi_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_revisi_tu` FOREIGN KEY (`id_tu`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_permohonan`
--
ALTER TABLE `riwayat_permohonan`
  ADD CONSTRAINT `fk_riwayat_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_riwayat_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `serah_terima_surat`
--
ALTER TABLE `serah_terima_surat`
  ADD CONSTRAINT `fk_serah_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `users` (`id_user`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_serah_surat` FOREIGN KEY (`id_surat`) REFERENCES `surat_terbit` (`id_surat`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `surat_terbit`
--
ALTER TABLE `surat_terbit`
  ADD CONSTRAINT `fk_surat_permohonan` FOREIGN KEY (`id_permohonan`) REFERENCES `permohonan_surat` (`id_permohonan`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
