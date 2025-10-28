CREATE TABLE bookShelf (
    id SERIAL PRIMARY KEY,
    number_of_books INT
);

CREATE TABLE book (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    description TEXT,
    serial_number VARCHAR(100),
    author VARCHAR(100),
    publisher VARCHAR(100),
    publish_date DATE,
    bookshelfId INT,
    CONSTRAINT fk_bookshelf FOREIGN KEY (bookshelfId) REFERENCES bookShelf(id)
);

CREATE TABLE category_book (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    bookId INT,
    CONSTRAINT fk_books FOREIGN KEY (bookId) REFERENCES book(id)
);

CREATE TABLE officer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(10),
    address TEXT
);

CREATE TABLE student (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    number_member VARCHAR(50),
    type VARCHAR(10)
);

CREATE TABLE borrow (
    id SERIAL PRIMARY KEY,
    officerId INT,
    studentId INT,
    bookId INT,
    borrowing_date DATE,
    return_date DATE,
    status VARCHAR(15),
    CONSTRAINT fk_officer FOREIGN KEY (officerId) REFERENCES officer(id),
    CONSTRAINT fk_student FOREIGN KEY (studentId) REFERENCES student(id),
    CONSTRAINT fk_book FOREIGN KEY (bookId) REFERENCES book(id)
);

INSERT INTO bookShelf (number_of_books) VALUES
(25),
(40),
(12),
(33),
(18),
(27),
(9),
(21),
(16),
(30);

INSERT INTO book (title, description, serial_number, author, publisher, publish_date, bookshelfId) VALUES
('Belajar SQL', 'Panduan dasar SQL', 'SN001', 'Andi Saputra', 'Gramedia', '2021-01-10', 1),
('Pemrograman Python', 'Dasar pemrograman Python untuk pemula', 'SN002', 'Rina Kartika', 'Erlangga', '2020-05-12', 2),
('Data Science 101', 'Pengenalan Data Science', 'SN003', 'Joko Santoso', 'Informatika', '2019-03-23', 3),
('Algoritma dan Struktur Data', 'Konsep algoritma dasar', 'SN004', 'Budi Wijaya', 'Gramedia', '2018-09-15', 4),
('Basis Data Lanjut', 'Topik lanjutan database', 'SN005', 'Siti Aminah', 'Andi Publisher', '2022-06-11', 5),
('Machine Learning', 'Konsep dan penerapan machine learning', 'SN006', 'Ahmad Fauzi', 'Elex Media', '2023-07-05', 6),
('Jaringan Komputer', 'Konsep jaringan komputer modern', 'SN007', 'Dewi Lestari', 'Erlangga', '2020-12-01', 7),
('Keamanan Siber', 'Dasar keamanan sistem informasi', 'SN008', 'Fajar Nugroho', 'Deepublish', '2021-11-20', 8),
('Sistem Operasi', 'Teori dan implementasi sistem operasi', 'SN009', 'Nina Rahmawati', 'Gramedia', '2019-08-17', 9),
('Pemrograman Web', 'Belajar HTML, CSS, dan JavaScript', 'SN010', 'Rahmat Hidayat', 'Andi Publisher', '2022-09-09', 10);

INSERT INTO category_book (name, bookId) VALUES
('Teknologi', 1),
('Pemrograman', 2),
('Data Science', 3),
('Algoritma', 4),
('Database', 5),
('Kecerdasan Buatan', 6),
('Jaringan', 7),
('Keamanan', 8),
('Sistem Operasi', 9),
('Web Development', 10);

INSERT INTO officer (name, phone_number, address) VALUES
('Andi Pratama', '0812345671', 'Jl. Merpati No.1'),
('Budi Santoso', '0812345672', 'Jl. Rajawali No.2'),
('Citra Dewi', '0812345673', 'Jl. Melati No.3'),
('Dedi Supriadi', '0812345674', 'Jl. Kenanga No.4'),
('Eka Yulianti', '0812345675', 'Jl. Anggrek No.5'),
('Fajar Rahman', '0812345676', 'Jl. Mawar No.6'),
('Gina Kartika', '0812345677', 'Jl. Dahlia No.7'),
('Hendra Saputra', '0812345678', 'Jl. Flamboyan No.8'),
('Indra Kurniawan', '0812345679', 'Jl. Kamboja No.9'),
('Joko Susilo', '0812345680', 'Jl. Teratai No.10');

INSERT INTO student (name, number_member, type) VALUES
('Ari Eka', 'ST001', 'SMA'),
('Bima Putra', 'ST002', 'SMA'),
('Cindy Lestari', 'ST003', 'SMA'),
('Doni Saputra', 'ST004', 'SMK'),
('Evi Marlina', 'ST005', 'SMA'),
('Fajar Hidayat', 'ST006', 'SMP'),
('Gina Rahma', 'ST007', 'SMK'),
('Hani Oktaviani', 'ST008', 'SMA'),
('Indra Wijaya', 'ST009', 'SMA'),
('Jeni Sari', 'ST010', 'SMP');

INSERT INTO borrow (officerId, studentId, bookId, borrowing_date, return_date, status) VALUES
(1, 1, 1, '2024-01-10', '2024-01-17', 'Returned'),
(2, 2, 2, '2024-02-05', '2024-02-12', 'Returned'),
(3, 3, 3, '2024-03-15', '2024-03-22', 'Returned'),
(4, 4, 4, '2024-04-20', '2024-04-27', 'Returned'),
(5, 5, 5, '2024-05-12', '2024-05-19', 'Returned'),
(6, 6, 6, '2024-06-25', '2024-07-02', 'Borrowed'),
(7, 7, 7, '2024-07-10', '2024-07-17', 'Borrowed'),
(8, 8, 8, '2024-08-01', '2024-08-08', 'Returned'),
(9, 9, 9, '2024-09-14', '2024-09-21', 'Returned'),
(10, 10, 10, '2024-10-05', '2024-10-12', 'Borrowed');

DELETE FROM borrow WHERE status = 'Returned';

ALTER TABLE borrow ADD penalty DECIMAL;

CREATE TABLE review(
    id SERIAL PRIMARY KEY,
    review TEXT
);

DROP TABLE review;