CREATE DATABASE BOOKSTORE;

USE BOOKSTORE;

select * from books;
select * from customers;
select * from orders;

-- BASIC QUERIES 

-- Q1. Retrieve all books in the "fiction" genre

SELECT * FROM books 
WHERE Genre = "Fiction"; 

-- Q2 Find books published afer the year 1950

SELECT * FROM books 
WHERE Published_Year >= 1950
order by Published_Year;

-- Q3 List all customers from the canada

SELECT * FROM Customers 
WHERE Country = "canada";

-- Q4 Show orders placed in November 2023

SELECT * FROM orders
WHERE Order_Date BETWEEN "01-11-2023" AND "30-11-2023";

-- Q5 Retrieve the total stock of books available

SELECT SUM(Stock) as Total_Stock FROM Books;

-- Q6 Find the details of the most expensive book

SELECT * FROM BOOKS 
ORDER BY Price Desc
LIMIT 1;

-- Q7 show all customers who ordered more than 1 quantity of a book

SELECT customers.*, orders.quantity 
FROM customers 
join orders
on customers.customer_id = orders.customer_id
where orders.quantity > 1;

-- Q8 Retrieve all orders where the total amount exceeds $20

SELECT * FROM orders
WHERE total_amount > 20;

-- Q9 List all genres available in the Books table.

SELECT DISTINCT Genre FROM books;

-- Q10 Find the book with the lowest stock

SELECT * FROM books 
ORDER BY stock 
LIMIT 1;

-- Q11 Calculate the total revenue generated from all orders

SELECT round(SUM(Total_Amount),2) as revenue
FROM orders;

-- ADVANCED QUERIES

-- Q1 Retrieve the total number of books sold for each genre

SELECT books.Genre, SUM(orders.quantity)
FROM books
JOIN orders
ON books.book_id = orders.book_id
group by books.genre;

-- Q2  Find the average price of books in the "Fantasy" genre

SELECT Genre, AVG(price) 
FROM books
WHERE genre = "Fantasy";

-- Q3 List customers who have placed at least 2 orders

SELECT customers.customer_id, customers.name, count(orders.order_id)
FROM customers 
JOIN orders
ON customers.customer_id = orders.customer_id 
group by customers.customer_id, customers.name
having count(orders.order_id) >= 1;

-- Q4 Find the most frequently ordered books

SELECT books.title, count(orders.book_id) 
FROM books
JOIN orders
ON books.book_id = orders.book_id
group by books.title
order by count(orders.book_id) DESC
limit 1;

-- Q5 Show the top 3 most expensive books of 'Fantasy' Genre 

SELECT * from books
WHERE genre = "Fantasy"
ORDER BY price DESC
limit 3;

-- Q6 Retrieve the total quantity of books sold by each author

SELECT books.author, sum(orders.quantity) as total_quantity
FROM books
JOIN orders
ON books.book_id = orders.book_id
group by books.author;

-- Q7  List the cities where customers who spent over $30 are located

select * from books;
select * from customers;
select * from orders;

SELECT DISTINCT customers.city, orders.total_amount
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id 
WHERE orders.total_amount > 30;

-- Q8  Find the customer who spent the most on orders

SELECT customers.name, SUM(orders.total_amount)
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
group by customers.name
order by SUM(orders.total_amount) desc 
limit 1;

-- Q9  Calculate the stock remaining after fulfilling all orders

SELECT books.book_id, books.title, books.stock,
coalesce(SUM(orders.quantity),0), books.stock - coalesce(SUM(orders.quantity),0) as remaining_stock
FROM books
LEFT JOIN orders
ON orders.book_id = books.book_id
group by books.book_id, books.title, books.stock;





