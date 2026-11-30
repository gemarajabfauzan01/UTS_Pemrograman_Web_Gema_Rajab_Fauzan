-- ============================================================
-- Database : db_petani_kopi
-- Aplikasi : Sistem Informasi Petani Kopi Giri Mekar
-- Cara pakai: phpMyAdmin -> tab Import -> pilih file ini -> Go
-- (file ini otomatis membuat database, tabel, dan data contoh)
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_petani_kopi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE db_petani_kopi;

-- Hapus tabel lama (panen dulu karena punya foreign key ke petani)
DROP TABLE IF EXISTS panen;
DROP TABLE IF EXISTS petani;

-- ------------------------------------------------------------
-- Tabel petani
-- ------------------------------------------------------------
CREATE TABLE petani (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_petani  VARCHAR(30)  NOT NULL UNIQUE,
  nama       VARCHAR(100) NOT NULL,
  alamat     TEXT         NOT NULL,
  luas_lahan DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Tabel panen (relasi ke petani lewat foreign key)
-- ------------------------------------------------------------
CREATE TABLE panen (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_petani     INT UNSIGNED NOT NULL,
  tanggal_panen DATE         NOT NULL,
  jumlah_panen  DECIMAL(10,2) NOT NULL,
  keterangan    TEXT NULL,
  FOREIGN KEY (id_petani) REFERENCES petani (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- Data contoh: petani
-- ------------------------------------------------------------
INSERT INTO petani (id_petani, nama, alamat, luas_lahan) VALUES
('3204011503850001', 'Budi Santoso',  'Kp. Giri Mekar, Desa Cikole',   2.50),
('3204012207900002', 'Siti Rahma',    'Kp. Pasir Angin, Desa Cikole',  1.75),
('3204010305820003', 'Agus Wijaya',   'Kp. Cibeureum, Desa Cikole',    3.20),
('3204011706880004', 'Dewi Lestari',  'Kp. Giri Mekar, Desa Cikole',   0.85),
('3204012511750005', 'Joko Prasetyo', 'Kp. Sukamaju, Desa Cikole',     2.00);

-- ------------------------------------------------------------
-- Data contoh: panen
-- (id_petani di sini mengacu ke petani.id: 1=Budi, 2=Siti, 3=Agus, 5=Joko)
-- ------------------------------------------------------------
INSERT INTO panen (id_petani, tanggal_panen, jumlah_panen, keterangan) VALUES
(1, '2026-11-10', 150.00, 'Kopi arabika, kualitas baik'),
(3, '2026-11-12', 210.00, 'Panen pertama musim ini'),
(2, '2026-11-15',  95.00, 'Kopi robusta'),
(5, '2026-11-18', 120.00, NULL);
