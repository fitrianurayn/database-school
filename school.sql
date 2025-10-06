-- ================================
-- 1. Membuat Database Sekolah
-- ================================
CREATE DATABASE sekolah;

-- ================================
-- 2. Membuat Tabel & Relasi
-- ================================
CREATE TABLE IF NOT EXISTS siswa (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(50) NOT NULL,
    umur INT,
    jurusan VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS nilai (
    id SERIAL PRIMARY KEY,
    siswa_id INT REFERENCES siswa(id),
    mata_pelajaran VARCHAR(100),
    nilai INT
);


-- ================================
-- 3. Isi Data (INSERT)
-- ================================
-- 10 siswa
INSERT INTO siswa (nama, umur, jurusan) VALUES
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Citra', 16, 'IPA'),
('Dewi', 17, 'Bahasa'),
('Eko', 16, 'IPA'),
('Farah', 16, 'IPS'),
('Gilang', 17, 'IPA'),
('Hana', 16, 'Bahasa'),
('Irfan', 17, 'IPA'),
('Joko', 16, 'IPS');

-- Nilai masing-masing siswa (1 nilai per siswa)
INSERT INTO nilai (siswa_id, mata_pelajaran, nilai) VALUES
(1, 'Matematika', 85),
(2, 'Bahasa Inggris', 90),
(3, 'Matematika', 88),
(4, 'Bahasa', 75),
(5, 'Matematika', 92),
(6, 'Bahasa Inggris', 80),
(7, 'Matematika', 87),
(8, 'Bahasa', 78),
(9, 'Matematika', 91),
(10, 'Bahasa Inggris', 83);

-- ================================
-- 4. Query Data (SELECT)
-- ================================
-- Tampilkan semua siswa
SELECT * FROM siswa;

-- Tampilkan nama siswa dengan jurusan IPA
SELECT nama FROM siswa WHERE jurusan = 'IPA';

-- Tampilkan nilai rata-rata tiap siswa
SELECT siswa.nama, AVG(nilai.nilai) AS rata_nilai
FROM siswa
JOIN nilai ON siswa.id = nilai.siswa_id
GROUP BY siswa.nama;

-- ================================
-- 5. Update & Delete
-- ================================
-- Update jurusan salah satu siswa
UPDATE siswa SET jurusan = 'IPA' WHERE nama = 'Budi';

-- Hapus satu data nilai siswa
DELETE FROM nilai WHERE siswa_id = 1;
