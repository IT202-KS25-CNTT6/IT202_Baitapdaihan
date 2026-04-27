CREATE DATABASE BookWormManagement;
USE BookWormManagement;

-- Tao bang Tac gia (authors)
-- Muc tieu: Luu tru thong tin dinh danh cua cac tac gia viet sach
CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT, -- Ma tac gia: Tu dong tang, duy nhat
    full_name VARCHAR(150) NOT NULL,    -- Ho ten: Khong duoc de trong
    birth_year INT,                    -- Nam sinh
    nationality VARCHAR(100)           -- Quoc tich
);

-- Tao bang Sach (books)
-- Muc tieu: Quan ly thong tin cac dau sach trong kho
CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT, -- Ma sach: Tu dong tang
    book_name VARCHAR(255) NOT NULL,   -- Ten sach: Khong duoc de trong
    category VARCHAR(100),             -- The loai
    author_id INT,                     -- Khoa ngoai: Lien ket voi bang authors
    -- Gia ban: Khong de trong (NOT NULL), mac dinh la 0, khong nho hon 0 (CHECK)
    price DECIMAL(15, 0) NOT NULL DEFAULT 0 CHECK (price >= 0), 
    publish_year INT,                  -- Nam xuat ban
    -- Thiet lap moi quan he voi bang authors
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

-- Tao bang Khach hang (customers)
-- Muc tieu: Luu tru thong tin lien lac va lich su dang ky cua khach hang
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT, -- Ma khach hang: Tu dong tang
    full_name VARCHAR(150) NOT NULL,   -- Ho ten khach hang
    -- Email: Khong duoc trung nhau (UNIQUE), khong duoc de trong
    email VARCHAR(150) UNIQUE NOT NULL, 
    -- So dien thoai: Khong duoc trung nhau (UNIQUE), khong duoc de trong
    phone VARCHAR(20) UNIQUE NOT NULL, 
    -- Ngay dang ky: Mac dinh la ngay hien tai khi tao tai khoan
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP 
);
-- Them du lieu vao bang authors
INSERT INTO authors (full_name, birth_year, nationality) VALUES 
('To Hoai', 1920, 'Vietnam'),
('J.K. Rowling', 1965, 'UK');

-- Them du lieu vao bang books (Kiem tra gia mac dinh va khoa ngoai)
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES 
('De Men Phieu Luu Ky', 'Van hoc', 1, 55000, 1941),
('Harry Potter', 'Fantasy', 2, 250000, 1997);

-- Them du lieu vao bang customers (Kiem tra ngay mac dinh va UNIQUE)
INSERT INTO customers (full_name, email, phone) VALUES 
('Đoan Kim Ha', 'ha.ha@email.com', '0901234567'),
('Nguyen Van Nam', 'nam.n@email.com', '0988776655');