CREATE TABLE lapangan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    lokasi VARCHAR(100),
    harga INT,
    gambar VARCHAR(255)
);

CREATE TABLE jadwal (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lapangan_id INT,
    tanggal DATE,
    jam VARCHAR(20),
    status ENUM('tersedia','dibooking') DEFAULT 'tersedia'
);

CREATE TABLE cart (
    id INT AUTO_INCREMENT PRIMARY KEY,
    lapangan_id INT NOT NULL,
    jadwal_id VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE booking (
    id INT AUTO_INCREMENT PRIMARY KEY,
    metode_pembayaran VARCHAR(50),
    total_harga INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE booking_detail (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    lapangan_id INT,
    jadwal_id VARCHAR(50),

    FOREIGN KEY (booking_id)
    REFERENCES booking(id)
);

