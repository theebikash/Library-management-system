CREATE DATABASE library_management;
use library_management;

CREATE TABLE books (
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(50) NOT NULL,
author VARCHAR(50) NOT NULL,
category VARCHAR(50),
price DECIMAL(10, 2)
);

CREATE TABLE members (
member_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
email VARCHAR(60) UNIQUE,
phone VARCHAR(10) NOT NULL
);

CREATE TABLE borrow_records (
borrow_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT,
book_id INT,
borrow_date INT,
return_date DATE,

FOREIGN KEY(member_id)
REFERENCES members(member_id),

FOREIGN KEY(book_id)
REFERENCES books(book_id)
);

INSERT INTO books
(title, author, category, price) VALUES
('Atomic habit', 'James clear', 'self-help', 500),
('Rich dad poor dad', 'Robert T kiyosaki', 'personal finance',  600),
('Clean code', 'Robert c Martin', 'Programming', 900);

INSERT INTO members (name, email, phone)
VALUES
('Bikash', 'biikash222@gmail.com', '9827768430'),
('Sharwan', 'sharwankumarsah9877', '9807784182');

INSERT INTO borrow_records (member_id, book_id, borrow_date)
VALUES
(1, 1, '2026-07-16'),
(2, 2, '2026-07-16');

show tables;

ALTER TABLE borrow_records
MODIFY borrow_date DATE;

SELECT * FROM books;
SELECT * FROM members;

SELECT members.name, books.title, borrow_records.borrow_date
FROM borrow_records
INNER JOIN members
ON borrow_records.member_id = members.member_id

INNER JOIN books
ON borrow_records.book_id = books.book_id;

SELECT members.name, COUNT(borrow_records.book_id) AS total_books
FROM members
INNER JOIN borrow_records
ON members.member_id = borrow_records.member_id

GROUP BY members.name;








