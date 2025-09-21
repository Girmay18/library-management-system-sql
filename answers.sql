-- ==============================
-- Library Management System SQL
-- ==============================

-- Create the database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- =================================
-- Table 1: Members
-- =================================
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    JoinDate DATE NOT NULL
);

-- =================================
-- Table 2: Authors
-- =================================
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Bio TEXT
);

-- =================================
-- Table 3: Books
-- =================================
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PublishedYear YEAR,
    Genre VARCHAR(50)
);

-- =================================
-- Table 4: BookAuthors (Many-to-Many relationship)
-- =================================
CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE
);

-- =================================
-- Table 5: Loans
-- =================================
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    Status ENUM('On Loan', 'Returned', 'Overdue') DEFAULT 'On Loan',
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE
);

-- ==============================
-- Sample Inserts (optional)
-- ==============================
-- Members
INSERT INTO Members (Name, Email, Phone, JoinDate)
VALUES ('John Doe', 'john@example.com', '1234567890', '2025-01-10'),
       ('Jane Smith', 'jane@example.com', '0987654321', '2025-02-15');

-- Authors
INSERT INTO Authors (Name, Bio)
VALUES ('J.K. Rowling', 'Author of Harry Potter series'),
       ('George Orwell', 'Author of 1984 and Animal Farm');

-- Books
INSERT INTO Books (Title, ISBN, PublishedYear, Genre)
VALUES ('Harry Potter and the Philosopher''s Stone', '9780747532699', 1997, 'Fantasy'),
       ('1984', '9780451524935', 1949, 'Dystopian');

-- BookAuthors
INSERT INTO BookAuthors (BookID, AuthorID)
VALUES (1, 1), -- Harry Potter → J.K. Rowling
       (2, 2); -- 1984 → George Orwell

-- Loans
INSERT INTO Loans (MemberID, BookID, LoanDate, Status)
VALUES (1, 1, '2025-09-20', 'On Loan'),
       (2, 2, '2025-09-21', 'On Loan');
