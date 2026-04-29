CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    book_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(100),
    year_published INT,
    quantity INT
);

CREATE TABLE Reader (
    reader_id VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) NOT NULL,
    birth_date DATE
);

CREATE TABLE Borrow_Card (
    card_id VARCHAR(10) PRIMARY KEY,
    borrow_date DATE,
    return_date DATE,
    reader_id VARCHAR(10),
    FOREIGN KEY (reader_id) REFERENCES Reader(reader_id)
);

CREATE TABLE Borrow_Detail (
    card_id VARCHAR(10),
    book_id VARCHAR(10),
    status VARCHAR(10),
    fee DECIMAL(10,2),
    PRIMARY KEY (card_id, book_id),
    FOREIGN KEY (card_id) REFERENCES Borrow_Card(card_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

ALTER TABLE Reader ADD address VARCHAR(255);

ALTER TABLE Book 
CHANGE year_published NamPhatHanh INT;

DROP TABLE Borrow_Detail;
DROP TABLE Borrow_Card;

INSERT INTO Book VALUES
('B001','Lập trình SQL căn bản','Nguyễn Văn A',2020,10),
('B002','Tuổi thơ dữ dội','Nguyễn Nhật Ánh',2018,5),
('B003','Mắt biếc','Nguyễn Nhật Ánh',2019,7),
('B004','Martin Eden','Jack London',2016,4),
('B005','The Call of the Wild','Jack London',2015,6);

INSERT INTO Reader (reader_id,name,email,phone,birth_date,address) VALUES
('R001','Nguyễn Văn B','b@gmail.com','0123','2000-01-01','HCM'),
('R002','Trần Văn C',NULL,'0456','1999-02-02','HN'),
('R003','Lê Thị D','d@gmail.com','0789','2001-03-03','DN'),
('R004','Phạm Văn E','e@gmail.com','0111','2002-04-04','HCM'),
('R005','Hoàng Văn F','f@gmail.com','0222','2000-05-05','HN');

INSERT INTO Borrow_Card VALUES
('PM001','2026-04-01','2026-04-10','R001'),
('PM002','2026-04-05','2026-04-15','R003'),
('PM003','2026-03-01','2026-03-10','R004'),
('PM004','2026-04-20','2026-04-30','R005'),
('PM005','2026-02-01','2026-02-10','R001');

INSERT INTO Borrow_Detail VALUES
('PM001','B001','Mới',10000),
('PM001','B002','Cũ',5000),
('PM002','B003','Mới',8000),
('PM003','B004','Cũ',6000),
('PM004','B005','Mới',9000);

SET SQL_SAFE_UPDATES = 0;
UPDATE Book
SET quantity = quantity + 5
WHERE author = 'Nguyễn Nhật Ánh';

DELETE FROM Reader
WHERE email IS NULL;

SELECT * 
FROM Book
WHERE NamPhatHanh BETWEEN 2015 AND 2023;

SELECT r.name, bc.card_id
FROM Reader r
JOIN Borrow_Card bc ON r.reader_id = bc.reader_id
WHERE MONTH(bc.borrow_date) = 4 
AND YEAR(bc.borrow_date) = 2026;

SELECT b.title
FROM Book b
JOIN Borrow_Detail bd ON b.book_id = bd.book_id
WHERE bd.card_id = 'PM001';

SELECT r.name, r.phone
FROM Reader r
JOIN Borrow_Card bc ON r.reader_id = bc.reader_id
JOIN Borrow_Detail bd ON bc.card_id = bd.card_id
JOIN Book b ON bd.book_id = b.book_id
WHERE b.title = 'Lập trình SQL căn bản';

SELECT bc.card_id, b.title, bd.status
FROM Borrow_Card bc
JOIN Borrow_Detail bd ON bc.card_id = bd.card_id
JOIN Book b ON bd.book_id = b.book_id
WHERE b.author = 'Jack London';