CREATE DATABASE LibraryDB;
CREATE SCHEMA library;

CREATE TABLE library.Books (
   book_id SERIAL PRIMARY KEY, -- SERIAL tự động tăng trong PostgreSQL (dùng INT IDENTITY(1,1) cho SQL Server hoặc INT AUTO_INCREMENT cho MySQL)
   title VARCHAR(100) NOT NULL,
   author VARCHAR(50) NOT NULL,
   published_year INT,
   price DECIMAL(10, 2) -- Khuyến nghị dùng DECIMAL cho giá tiền thay vì FLOAT
);

ALTER TABLE library.Books ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
DROP TABLE library.Books;