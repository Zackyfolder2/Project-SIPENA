-- SIPENA - Migrasi Tahap 1
-- Perbaikan tabel permohonan_surat untuk Pemohon tanpa login.
-- Jalankan satu kali pada database db_sipena.
-- Disarankan backup database sebelum migrasi.
--
-- Kolom nama_pemohon sementara mengizinkan NULL agar data permohonan
-- lama (jika ada) tidak menyebabkan migrasi gagal. Form pengajuan
-- tetap harus mewajibkan nama pemohon.

ALTER TABLE `permohonan_surat`
    MODIFY COLUMN `kode_permohonan` VARCHAR(40) NOT NULL,
    ADD COLUMN `nama_pemohon` VARCHAR(100) DEFAULT NULL AFTER `kode_permohonan`,
    ADD COLUMN `nomor_identitas` VARCHAR(30) DEFAULT NULL AFTER `nama_pemohon`,
    ADD COLUMN `kelas_jabatan` VARCHAR(50) DEFAULT NULL AFTER `nomor_identitas`,
    ADD COLUMN `email_pemohon` VARCHAR(100) DEFAULT NULL AFTER `kelas_jabatan`,
    ADD COLUMN `no_telepon_pemohon` VARCHAR(20) DEFAULT NULL AFTER `email_pemohon`,
    MODIFY COLUMN `status` VARCHAR(30) NOT NULL DEFAULT 'diajukan';
