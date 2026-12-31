-- 1. Perbesar panjang nama field dan label
ALTER TABLE `field_surat`
    MODIFY COLUMN `nama_field` VARCHAR(50) NOT NULL,
    MODIFY COLUMN `label_field` VARCHAR(60) NOT NULL;

-- 2. Masukkan field formulir 10 kategori surat
INSERT INTO `field_surat`
    (`id_kategori`, `nama_field`, `label_field`,
     `tipe_field`, `opsi`, `wajib`, `urutan`)
VALUES

-- KATEGORI 1: Pernyataan Mengundurkan Diri
(1, 'nama_orang_tua_wali', 'Nama orang tua/wali', 'text', NULL, 1, 1),
(1, 'alamat_orang_tua_wali', 'Alamat orang tua/wali', 'textarea', NULL, 1, 2),
(1, 'nama_siswa', 'Nama siswa', 'text', NULL, 1, 3),
(1, 'nis', 'NIS', 'text', NULL, 1, 4),
(1, 'tempat_tanggal_lahir_siswa', 'Tempat dan tanggal lahir siswa', 'text', NULL, 1, 5),
(1, 'alamat_siswa', 'Alamat siswa', 'textarea', NULL, 1, 6),
(1, 'alasan_mengundurkan_diri', 'Alasan mengundurkan diri', 'textarea', NULL, 1, 7),

-- KATEGORI 2: Berita Acara Kegiatan
(2, 'nama_kegiatan_rapat', 'Nama kegiatan/rapat', 'text', NULL, 1, 1),
(2, 'hari_dan_tanggal', 'Hari dan tanggal', 'text', NULL, 1, 2),
(2, 'penyelenggara', 'Penyelenggara', 'text', NULL, 1, 3),
(2, 'tujuan_kegiatan', 'Tujuan kegiatan', 'textarea', NULL, 1, 4),
(2, 'tahun_pelajaran', 'Tahun pelajaran', 'text', NULL, 1, 5),
(2, 'kelas_kelompok', 'Kelas/kelompok', 'text', NULL, 1, 6),
(2, 'jumlah_peserta_siswa', 'Jumlah peserta/siswa', 'number', NULL, 1, 7),
(2, 'persentase_rapat_kelulusan', 'Persentase (rapat kelulusan)', 'number', NULL, 1, 8),
(2, 'hasil_keputusan', 'Hasil/keputusan', 'textarea', NULL, 1, 9),

-- KATEGORI 3: Bersedia Menerima Guru
(3, 'nama_guru', 'Nama guru', 'text', NULL, 1, 1),
(3, 'jenis_kelamin', 'Jenis kelamin', 'select', '["Laki-laki","Perempuan"]', 1, 2),
(3, 'tempat_tanggal_lahir', 'Tempat dan tanggal lahir', 'text', NULL, 1, 3),
(3, 'jabatan', 'Jabatan', 'text', NULL, 1, 4),
(3, 'tanggal_mulai_bertugas', 'Tanggal mulai bertugas', 'date', NULL, 1, 5),
(3, 'nip', 'NIP (isi - jika tidak ada)', 'text', NULL, 1, 6),

-- KATEGORI 4: Keterangan Aktif Belajar
(4, 'nama_siswa', 'Nama siswa', 'text', NULL, 1, 1),
(4, 'tempat_tanggal_lahir', 'Tempat dan tanggal lahir', 'text', NULL, 1, 2),
(4, 'jenis_kelamin', 'Jenis kelamin', 'select', '["Laki-laki","Perempuan"]', 1, 3),
(4, 'kelas', 'Kelas', 'select', '["I","II","III","IV","V","VI"]', 1, 4),
(4, 'nama_ayah', 'Nama ayah', 'text', NULL, 1, 5),
(4, 'nomor_rekening', 'Nomor rekening', 'text', NULL, 1, 6),

-- KATEGORI 5: Keterangan Dapodik
-- Tidak memasukkan field alasan/informasi mutasi.
(5, 'nama_siswa', 'Nama siswa', 'text', NULL, 1, 1),
(5, 'jenis_kelamin', 'Jenis kelamin', 'select', '["Laki-laki","Perempuan"]', 1, 2),
(5, 'nisn', 'NISN', 'text', NULL, 1, 3),
(5, 'sekolah_asal', 'Sekolah asal', 'text', NULL, 1, 4),

-- KATEGORI 6: Menerima Siswa Pindahan
(6, 'nama_siswa', 'Nama siswa', 'text', NULL, 1, 1),
(6, 'jenis_kelamin', 'Jenis kelamin', 'select', '["Laki-laki","Perempuan"]', 1, 2),
(6, 'tempat_tanggal_lahir', 'Tempat dan tanggal lahir', 'text', NULL, 1, 3),
(6, 'nama_orang_tua_wali', 'Nama orang tua/wali', 'text', NULL, 1, 4),
(6, 'pekerjaan_orang_tua_wali', 'Pekerjaan orang tua/wali', 'text', NULL, 1, 5),
(6, 'alamat_orang_tua_wali', 'Alamat orang tua/wali', 'textarea', NULL, 1, 6),
(6, 'diterima_di_kelas', 'Diterima di kelas', 'select', '["I","II","III","IV","V","VI"]', 1, 7),
(6, 'lampiran_surat_permohonan_pindah', 'Lampiran surat permohonan pindah', 'file', NULL, 1, 8),

-- KATEGORI 7: Keterangan Pindah Sekolah
(7, 'nama_siswa', 'Nama siswa', 'text', NULL, 1, 1),
(7, 'tempat_tanggal_lahir', 'Tempat dan tanggal lahir', 'text', NULL, 1, 2),
(7, 'jenis_kelamin', 'Jenis kelamin', 'select', '["Laki-laki","Perempuan"]', 1, 3),
(7, 'kelas', 'Kelas', 'select', '["I","II","III","IV","V","VI"]', 1, 4),
(7, 'nama_orang_tua_wali', 'Nama orang tua/wali', 'text', NULL, 1, 5),
(7, 'hubungan', 'Hubungan (Ayah/Ibu/Wali)', 'select', '["Ayah","Ibu","Wali"]', 1, 6),
(7, 'pekerjaan_orang_tua_wali', 'Pekerjaan orang tua/wali', 'text', NULL, 1, 7),
(7, 'sekolah_tujuan', 'Sekolah tujuan', 'text', NULL, 1, 8),
(7, 'lampiran_surat_permohonan_pindah', 'Lampiran surat permohonan pindah', 'file', NULL, 1, 9),

-- KATEGORI 8: Tugas Kegiatan Dinas
(8, 'nama_guru_staf', 'Nama guru/staf', 'text', NULL, 1, 1),
(8, 'nip', 'NIP (isi - jika tidak ada)', 'text', NULL, 1, 2),
(8, 'jabatan', 'Jabatan', 'text', NULL, 1, 3),
(8, 'nama_kegiatan', 'Nama kegiatan', 'text', NULL, 1, 4),
(8, 'hari_tanggal', 'Hari/tanggal (boleh rentang)', 'text', NULL, 1, 5),
(8, 'pukul', 'Pukul', 'text', NULL, 1, 6),
(8, 'tempat', 'Tempat', 'text', NULL, 1, 7),

-- KATEGORI 9: Undangan Orang Tua Murid Baru
(9, 'penerima', 'Penerima (Kepada Yth)', 'text', NULL, 1, 1),
(9, 'tujuan_undangan', 'Tujuan undangan', 'textarea', NULL, 1, 2),
(9, 'berkas_yang_dibawa', 'Berkas yang dibawa (satu per baris)', 'textarea', NULL, 1, 3),
(9, 'batas_waktu_penyerahan', 'Batas waktu penyerahan', 'date', NULL, 1, 4),
(9, 'catatan_nb', 'Catatan (NB)', 'textarea', NULL, 0, 5),

-- KATEGORI 10: Undangan Rapat/Silaturahmi
(10, 'penerima', 'Penerima (Kepada Yth)', 'text', NULL, 1, 1),
(10, 'tujuan_nama_kegiatan', 'Tujuan/nama kegiatan', 'textarea', NULL, 1, 2),
(10, 'hari_dan_tanggal', 'Hari dan tanggal', 'text', NULL, 1, 3),
(10, 'jam', 'Jam', 'text', NULL, 1, 4),
(10, 'tempat', 'Tempat', 'text', NULL, 1, 5);
