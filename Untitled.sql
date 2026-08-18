-- STARTING THE SCRIPT 
START TRANSACTION;

-- DROPPING CHILD FIRST
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Authors;
DROP TABLE IF EXISTS Resources;
DROP TABLE IF EXISTS Course_Materials;
DROP TABLE IF EXISTS Departments;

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

CREATE TABLE Departments (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    email VARCHAR(100) DEFAULT "N/A"
    );

CREATE TABLE Resources (
	resource_id INT PRIMARY KEY AUTO_INCREMENT,
	title VARCHAR(100) NOT NULL,
    author VARCHAR(100) DEFAULT "Unknown",
    publication_year INT DEFAULT NUll,
    resource_type VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);   

CREATE TABLE Course_Materials (
	materials_id INT PRIMARY KEY AUTO_INCREMENT,
    materials_name VARCHAR(100) NOT NULL,
	materials_type VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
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

INSERT INTO Departments (dept_name, location, email) VALUES 
('Health Science', 'South Campus', 'hs@university.edu'),
('Engineering', 'North Campus', 'eng@university.edu');

INSERT INTO Resources (title, author, publication_year, resource_type, dept_id) VALUES
('Dummies of Anatomy', 'John Doe', 1990, 'Book', 1),
('Python Bible', 'P B Master', 2000, 'Book', 2);

INSERT INTO Course_Materials (materials_name, materials_type, dept_id) VALUES
('Health 101', 'Article', 1),
('Coding Guru', 'Book', 2);

-- ROLLBACK
COMMIT

