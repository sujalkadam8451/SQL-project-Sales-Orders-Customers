CREATE DATABASE OnlineBookstore;
USE ONLINEBOOKSTORE;

CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM BOOKS;
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;

-- 1) Retrieve all books in the "Fiction" genre:

SELECT * FROM BOOKS
WHERE GENRE = "FICTION";

-- 2) Find books published after the year 1950:

SELECT * FROM BOOKS 
WHERE PUBLISHED_YEAR > 1950;

-- 3) List all customers from the Canada:

SELECT * FROM CUSTOMERS
WHERE COUNTRY = "CANADA";

-- 4) Show orders placed in November 2023:

SELECT * FROM ORDERS 
WHERE MONTH(ORDER_DATE) = "11" AND YEAR(ORDER_DATE) = "2023";

-- 5) Retrieve the total stock of books available:

SELECT SUM(STOCK) AS TOTAL_BOKS FROM BOOKS;

-- 6) Find the details of the most expensive book:

SELECT * FROM BOOKS
WHERE PRICE = (SELECT MAX(PRICE) FROM BOOKS);

-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT * FROM CUSTOMERS
WHERE CUSTOMER_ID IN (
						SELECT CUSTOMER_ID FROM ORDERS
                        WHERE QUANTITY > 1
					);

SELECT *
FROM CUSTOMERS C
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE O.QUANTITY > 1;


-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT * FROM ORDERS 
WHERE TOTAL_AMOUNT > 20;

-- 9) List all genres available in the Books table:

SELECT DISTINCT GENRE FROM BOOKS;

-- 10) Find the book with the lowest stock:

SELECT * FROM BOOKS
WHERE STOCK = (
				SELECT MIN(STOCK) FROM BOOKS
			);

-- 11) Calculate the total revenue generated from all orders:

	SELECT SUM(QUANTITY * TOTAL_AMOUNT) AS REVENUE 
    FROM ORDERS;

-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

SELECT B.GENRE , SUM(O.QUANTITY) AS TOTAL_BOOKS_SOLD FROM BOOKS B
JOIN ORDERS O
ON B.BOOK_ID = O.BOOK_ID
GROUP BY B.GENRE
ORDER BY TOTAL_BOOKS_SOLD  DESC;

-- 2) Find the average price of books in the "Fantasy" genre:

SELECT AVG(PRICE) AS ARG_PRICE FROM BOOKS
WHERE GENRE="FANTASY";

-- 3) List customers who have placed at least 2 orders:

SELECT C.NAME,O.customer_id, count(O.order_id) AS TOTAL_ORDERS
FROM ORDERS O
JOIN CUSTOMERS C
ON O.CUSTOMER_ID = C.CUSTOMER_ID
GROUP BY O.CUSTOMER_ID
HAVING TOTAL_ORDERS >=2;

-- 4) Find the most frequently ordered book:

SELECT BOOK_ID,COUNT(BOOK_ID) AS TOTAL_ORDERS
FROM ORDERS 
GROUP BY BOOK_ID 
ORDER BY TOTAL_ORDERS DESC
LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT * FROM BOOKS
WHERE GENRE = "FANTASY"
ORDER BY PRICE DESC
LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

SELECT B.AUTHOR,SUM(O.QUANTITY) AS TOTAL_SOLD
FROM ORDERS O 
JOIN BOOKS B
ON B.BOOK_ID = O.BOOK_ID
GROUP BY B.AUTHOR;


-- 7) List the cities where customers who spent over $30 are located:

SELECT DISTINCT C.CITY, O.TOTAL_AMOUNT
FROM CUSTOMERS C
JOIN ORDERS O 
ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE O.TOTAL_AMOUNT > 30;

-- 8) Find the customer who spent the most on orders:

SELECT C.CUSTOMER_ID,C.NAME,SUM(O.TOTAL_AMOUNT) AS TOTAL_AMOUNT
FROM CUSTOMERS C 
JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID
ORDER BY TOTAL_AMOUNT DESC
LIMIT 1;

-- 9) Calculate the stock remaining after fulfilling all orders:

SELECT B.BOOK_ID, B.TITLE, B.STOCK, COALESCE(SUM(O.QUANTITY),0) AS ORDER_QUANTITY,
		B.STOCK - COALESCE(SUM(O.QUANTITY),0) AS REMANING_QUENTITY
FROM BOOKS B 
LEFT JOIN ORDERS O 
ON B.BOOK_ID = O.BOOK_ID
GROUP BY B.BOOK_ID;

