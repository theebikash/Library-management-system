Library Management Database

Description
The Library Management Database is a MySQL project designed to managed books, library members, and book borrowing records. This project demonstrates fundamental database design concepts and SQL operations that are commonly used in backend development.
Features
- Manage library books
- Store member information
- Track borrowed books
- Retrieve data using SQL quiries and JOINs

Database Structure
1. Books
Stores information about books.
Column         
book_id (Ubique id)
title
author
category
price   

2. Members
Stores information about library members.
Column
member_id (Unique)
name
email
phone

3. Borrow Records
Stores information about borrowed books.
Column
borrow_id
member_id
book_id
borrow_date
return_date

Database Relationship

Members ---> Borrow Records <---- Books
One member can borrow many books, and one book can be borrowed many times over time.

SQL Concept Used
- CREATE DATABASE
- CREATE TABLE
- INSERT
- SELECT
- UPDATE
- DELETE
- WHERE
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- GROUP BY
- COUNT()
- AUTO_INCREMENT
- UNIQUE
- NOT NULL

TOOL USED
- MySQL Workbence