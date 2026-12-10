Create database Library;
use library;

Create table books(
book_id INT PRIMARY KEY,
book_name varchar(100),
Author_id INT,
Category varchar(50),
isbn varchar(50),
published_date DATE,
Price INT,
Available_copies int
);
SELECT * from books;
INSERT INTO books
(book_id , book_name, author_id, category,isbn, published_date, price, available_copies)
values
(101 ,'Harry poter',201,'Magical Power','mp','2012-04-26',5000,10),
(102 ,'it ends with us',202,'rom com','rc','2023-12-21',5600,20),
(103 ,'satori',203,'motivational','mm','2025-08-20',3200,25);

SELECT * FROM BOOKS;
Create table authors(
author_id INT PRIMARY KEY,
name varchar(50),
email varchar(100)
);

INSERT INTO authors
(author_id , name , email)
VALUES 
(201,'ritvik singh','ritviksingh32@gmail.com'),
(202,'collen hoover','collenhoover45@gmail.com'),
(203,'meera bai','meerabai89@gmail.com');
SELECT * FROM AUTHORS;

CREATE TABLE Members(
member_id INT PRIMARY KEY,
name VARCHAR(50),
email varchar(100),
phone_number int(20),
membership_date date
);

Insert into members
(member_id , name , email , phone_number, membership_date)
values
(301 , 'drashti' ,'drashtipatel32@gamil.com', 9106650440,2026-2-15),
(302 , 'ami' ,'amiipatel3@gamil.com', 9556891440,2026-3-5),
(303 , 'piyu' ,'piyu23@gamil.com', 9123678440,2026-4-22);

select * from members;


CREATE TABLE transaction (
    transaction_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES book(book_ID)
);

INSERT INTO transaction
(transaction_id, member_id, book_id, borrow_date,
 return_date, fine_amount)
VALUES
(401, 301, 101, '2026-05-01', '2026-05-20', 500),
(402, 302, 102, '2026-05-10', '2026-05-30', 300),
(403, 303, 103, '2026-06-04', '2026-06-24', 1000);
INSERT INTO BOOKS values
(104 ,'pretty you',204,'beauty','mp','2012-10-26',5500,3);

insert into members values
(304 , 'yachita' ,'yachitapatel09@gamil.com', 9123450440,2026-5-25);

insert into authors values
(204,'reema pancholi','reemapancholi432@gmail.com');

update books
set available_copies = 20
where book_id = 1;

SELECT *
FROM books
WHERE published_date > DATE_SUB(CURDATE(), INTERVAL 15 YEAR);

SELECT *
FROM Books
ORDER BY Price DESC
LIMIT 1;

SELECT *
FROM Members
WHERE JoinDate < '2022-01-01';

SELECT *
FROM Books
WHERE Category = 'romcom'
AND Price > 500;

SELECT *
FROM Books
WHERE Availability = 'Not Available';

SELECT *
FROM Members
ORDER BY MemberName ASC;

SELECT Members.MemberName, Books.BookName
FROM Members
INNER JOIN transaction
ON Members.MemberID = transaction.MemberID
INNER JOIN Books
ON transaction.BookID = Books.BookID;

SELECT Category, COUNT(*) AS TotalBooks
FROM Books
GROUP BY Category;

SELECT COUNT(*) AS TotalBooks
FROM Books;

SELECT AVG(Price) AS AveragePrice
FROM Books;

SELECT SUM(Fine) AS TotalFines
FROM transaction;

SELECT Books.BookName, Authors.AuthorName
FROM Books
INNER JOIN Authors
ON Books.AuthorID = Authors.AuthorID;


SELECT Members.MemberName, Transactions.*
FROM Members
INNER JOIN Transactions
ON Members.MemberID = Transactions.MemberID;

SELECT Books.BookName, Authors.AuthorName
FROM Books
INNER JOIN Authors
ON Books.AuthorID = Authors.AuthorID;

SELECT Members.MemberName, Books.BookName
FROM Members
LEFT JOIN Borrowing
ON Members.MemberID = transaction.MemberID
LEFT JOIN Books
ON Borrowing.BookID = Books.BookID;

SELECT Books.BookName
FROM transaction
RIGHT JOIN Books
ON transaction.BookID = Books.BookID
WHERE transaction.BookID IS NULL;

SELECT Books.BookName
FROM Books
LEFT JOIN transaction
ON Books.BookID = transaction.BookID
WHERE transaction.BookID IS NULL

UNION

SELECT Books.BookName
FROM Books
RIGHT JOIN transaction
ON Books.BookID = transaction.BookID
WHERE Books.BookID IS NULL;

SELECT BookName
FROM Books
WHERE BookID IN (
    SELECT BookID
    FROM Borrowing
    WHERE MemberID IN (
        SELECT MemberID
        FROM Members
        WHERE YEAR(JoinDate) = 2022
    )
);

SELECT BookName
FROM Books
WHERE BookID = (
    SELECT BookID
    FROM Borrowing
    GROUP BY BookID
    ORDER BY COUNT(*) DESC
    LIMIT 1
);


SELECT *
FROM Members
WHERE MemberID NOT IN (
    SELECT MemberID
    FROM transaction
);

SELECT YEAR(PublishedDate) AS PublicationYear,
       COUNT(*) AS TotalBooks
FROM Books
GROUP BY YEAR(PublishedDate)
ORDER BY PublicationYear;

SELECT MemberID, BookID,
       DATEDIFF(ReturnDate, BorrowDate) AS BorrowingDays
FROM transaction;

SELECT DATE_FORMAT(BorrowDate, '%d-%m-%y') AS BorrowDate
FROM transaction;

SELECT UPPER(BookName) AS UppercaseTitle
FROM Books;

SELECT TRIM(AuthorName) AS CleanAuthorName
FROM Authors;

SELECT MemberName,
       COALESCE(Email, 'Not Provided') AS Email
FROM Members;

SELECT BookID,
       COUNT(*) AS TotalBorrowed,
       RANK() OVER (
           ORDER BY COUNT(*) DESC
       ) AS BookRank
FROM transaction
GROUP BY BookID;

SELECT MemberID, BorrowDate,
       COUNT(*) OVER (
           PARTITION BY MemberID
           ORDER BY BorrowDate
       ) AS CumulativeBorrowed
FROM transaction;

SELECT AVG(MonthlyBorrowed) AS AverageBooks
FROM (
    SELECT COUNT(*) AS MonthlyBorrowed
    FROM Borrowing
    WHERE BorrowDate >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
    GROUP BY YEAR(BorrowDate), MONTH(BorrowDate)
) AS MonthlyData;

SELECT MemberID, MemberName,
CASE
    WHEN MemberID IN (
        SELECT MemberID
        FROM transaction
    )
    THEN 'Active'
END AS MemberStatus
FROM Members
WHERE MemberID IN (
    SELECT MemberID
    FROM transaction
);

SELECT MemberID, MemberName,
CASE
    WHEN MemberID NOT IN (
        SELECT MemberID
        FROM transaction
    )
    THEN 'Inactive'
END AS MemberStatus
FROM Members
WHERE MemberID NOT IN (
    SELECT MemberID
    FROM transaction
);

SELECT 
    Title,
    PublishedYear,
    CASE
        WHEN PublishedYear > 2020 THEN 'New Arrival'
        ELSE 'Old Book'
    END AS Book_Category
FROM Book;

UPDATE Books
SET Category = 'Classic'
WHERE Published_Year < 2000;

UPDATE BookS
SET Category = 'Regular'
WHERE Published_Year >= 2000;










































