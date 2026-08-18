-- STARTING THE SCRIPT 
START TRANSACTION;

-- DROPPING CHILD FIRST
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Authors;

-- CREATING TABLES
CREATE TABLE Authors (
author_id INT PRIMARY KEY,
author_name VARCHAR(100) NOT NULL,
country VARCHAR(50)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(50),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    borrower_name VARCHAR(100),
    loan_date DATE,
    book_id INT,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);
-- INSERT DATA
INSERT INTO Authors (author_id, author_name, country) VALUES 
(1, 'J.K. Rowling', 'UK'),
(2, 'George R.R. Martin', 'USA'),
(3, 'J.R.R. Tolkien', 'UK');

INSERT INTO Books (book_id, title, genre, author_id) VALUES 
(101, 'Harry Potter and the Sorcerer Stone', 'Fantasy', 1),
(102, 'A Game of Thrones', 'Fantasy', 2),
(103, 'The Hobbit', 'Fantasy', 3);

INSERT INTO Loans (loan_id, borrower_name, loan_date, book_id) VALUES 
(501, 'Alice Smith', '2023-10-01', 101),
(502, 'Bob Jones', '2023-10-05', 102),
(503, 'Charlie Brown', '2023-10-10', 103);

ROLLBACK
-- COMMMIT

