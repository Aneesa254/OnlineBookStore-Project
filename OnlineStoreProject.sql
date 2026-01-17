-- Create Database
CREATE DATABASE OnlineBookstore;


-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Basic Questions
-- 1) Retrieve all books in the "Fiction" genre:
SELECT * FROM Books 
WHERE Genre='Fiction';

-- 2) Find books published after the year 1950:
SELECT * FROM Books 
WHERE Published_year>1950;

-- 3) List all customers from the Canada:
SELECT * FROM Customers 
WHERE country='Canada';

-- 4) Show orders placed in November 2023:
SELECT * FROM Orders 
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_Stock
From Books;

-- 6) Find the details of the most expensive book:
SELECT * FROM books
ORDER BY price DESC
LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT customers.Name, orders.Quantity
FROM customers
JOIN orders
ON customers.Customer_ID = orders.Customer_ID
WHERE orders.Quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM orders
WHERE Total_Amount>20
ORDER BY Total_Amount;

-- 9) List all genres available in the Books table:
SELECT DISTINCT(Genre) FROM books
ORDER BY Genre;

-- 10) Find the book with the lowest stock:
SELECT * FROM books
ORDER BY Stock ASC
LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(Total_Amount) as Revenue
FROM orders;

-- Advance Questions : 
-- 1) Retrieve the total number of books sold for each genre:
SELECT B.Genre, SUM(O.Quantity) AS Total_Books_Sold
FROM books B
JOIN orders O
ON O.Book_ID = B.Book_ID
GROUP BY B.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:
SELECT Genre, AVG(Price) 
FROM books
WHERE Genre = 'Fantasy'
GROUP BY Genre;


-- 3) List customers who have placed at least 2 orders:
SELECT O.customer_id, C.name, COUNT(O.Order_id) AS ORDER_COUNT
FROM orders O
JOIN customers C 
ON O.customer_id = C.customer_id
GROUP BY O.customer_id, C.name
HAVING COUNT(Order_id) >=2;


-- 4) Find the most frequently ordered book:
SELECT O.Book_ID, B.Title, COUNT(Order_id) AS Order_count
FROM orders O
JOIN books B
ON O.Book_ID = B.Book_ID
GROUP BY O.Book_ID, B.Title
ORDER BY Order_count DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM Books 
WHERE Genre= 'Fantasy'
ORDER BY Price DESC 
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT B.Author, SUM(O.Quantity) AS Total_Books_Sold
FROM books B
JOIN orders O
ON O.Book_ID = B.Book_ID
GROUP BY B.Author
ORDER BY Total_Books_Sold DESC;


-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT(C.City), O.Total_Amount
FROM customers C
JOIN orders O
ON C.Customer_ID = O.Customer_ID
WHERE Total_Amount > 30
ORDER BY Total_Amount;

-- 8) Find the customer who spent the most on orders:
SELECT C.Customer_ID, C.Name, SUM(O.Total_Amount) AS Total_Spent
FROM customers C
JOIN orders O
ON C.Customer_ID = O.Customer_ID
GROUP BY C.Customer_ID, C.Name
ORDER BY Total_Spent DESC
LIMIT 1;


-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT B.Book_ID, B.Title, b.Stock, COALESCE(SUM(O.Quantity),0) AS Order_Quatity,
B.Stock-COALESCE(SUM(O.Quantity),0)  AS Remaining_Quantity
FROM books B
LEFT JOIN orders O
ON B.Book_ID = O.Book_ID
GROUP BY B.Book_ID
ORDER BY B.Book_ID;


