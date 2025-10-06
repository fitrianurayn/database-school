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
