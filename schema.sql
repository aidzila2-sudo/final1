-- =====================================================
-- DATABASE: hotel.db
-- SISTEM RESERVASI HOTEL MINI
-- Disesuaikan dengan ERD & Use Case Diagram
-- =====================================================

CREATE TABLE admin (
    id_admin  INTEGER PRIMARY KEY AUTOINCREMENT,
    username  TEXT NOT NULL UNIQUE,
    password  TEXT NOT NULL,
    nama      TEXT NOT NULL
);

CREATE TABLE customer (
    id_customer INTEGER PRIMARY KEY AUTOINCREMENT,
    nama        TEXT NOT NULL,
    email       TEXT,
    no_hp       TEXT,
    alamat      TEXT
);

CREATE TABLE kamar (
    id_kamar     INTEGER PRIMARY KEY AUTOINCREMENT,
    no_kamar     TEXT NOT NULL UNIQUE,
    tipe_kamar   TEXT NOT NULL,
    kapasitas    INTEGER NOT NULL DEFAULT 2,
    harga_malam  REAL NOT NULL DEFAULT 0,
    status_kamar TEXT NOT NULL DEFAULT 'Tersedia'   -- Tersedia / Terisi
);

CREATE TABLE reservasi (
    id_reservasi INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id  INTEGER NOT NULL,
    tgl_checkin  TEXT NOT NULL,
    tgl_checkout TEXT NOT NULL,
    total_harga  REAL NOT NULL DEFAULT 0,
    status_res   TEXT NOT NULL DEFAULT 'Menunggu Pembayaran', -- Menunggu Pembayaran / Terkonfirmasi / Selesai / Batal
    FOREIGN KEY (customer_id) REFERENCES customer(id_customer)
);

CREATE TABLE detail_reservasi (
    id_detail     INTEGER PRIMARY KEY AUTOINCREMENT,
    reservasi_id  INTEGER NOT NULL,
    kamar_id      INTEGER NOT NULL,
    harga_satuan  REAL NOT NULL,
    jumlah_malam  INTEGER NOT NULL,
    subtotal      REAL NOT NULL,
    FOREIGN KEY (reservasi_id) REFERENCES reservasi(id_reservasi),
    FOREIGN KEY (kamar_id) REFERENCES kamar(id_kamar)
);

CREATE TABLE pembayaran (
    id_pembayaran INTEGER PRIMARY KEY AUTOINCREMENT,
    reservasi_id  INTEGER NOT NULL,
    metode_bayar  TEXT NOT NULL,
    tgl_bayar     TEXT NOT NULL,
    status_bayar  TEXT NOT NULL DEFAULT 'Belum Lunas', -- Belum Lunas / Lunas
    FOREIGN KEY (reservasi_id) REFERENCES reservasi(id_reservasi)
);

-- =====================================================
-- DATA DUMMY
-- =====================================================

INSERT INTO admin (username, password, nama) VALUES
('admin', 'admin123', 'Administrator Hotel');

INSERT INTO customer (nama, email, no_hp, alamat) VALUES
('Andi Saputra', 'andi@mail.com', '081234567890', 'Jl. Merdeka No. 1, Bandung'),
('Siti Nurhaliza', 'siti@mail.com', '081298765432', 'Jl. Sudirman No. 10, Jakarta'),
('Budi Hartono', 'budi@mail.com', '081345678901', 'Jl. Diponegoro No. 5, Soreang');

INSERT INTO kamar (no_kamar, tipe_kamar, kapasitas, harga_malam, status_kamar) VALUES
('101', 'Standard', 2, 250000, 'Tersedia'),
('102', 'Standard', 2, 250000, 'Tersedia'),
('201', 'Deluxe', 2, 400000, 'Tersedia'),
('202', 'Deluxe', 3, 450000, 'Tersedia'),
('301', 'Suite', 4, 750000, 'Tersedia');
