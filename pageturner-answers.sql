-- TIER 1
-- Question 1
-- List every book's title and price, with the most expensive first.
SELECT title, price FROM books ORDER BY price DESC;

-- Question 2
-- Show the titles and publication years of all books published after the year 2000.
SELECT title, publication_year FROM books WHERE publication_year > 2000;

-- Question 3
-- List the full details of all customers from the USA.
SELECT * FROM customers WHERE country = "USA";

-- Question 4
-- The marketing team wants to know which countries we have customers in. List each country only once.
SELECT DISTINCT country FROM customers;

-- Question 5
-- Show the 5 cheapest books (title and price).
SELECT title, price FROM books ORDER BY price LIMIT 5;

-- Question 6
-- Find every book whose title contains the word "Foundation".
SELECT title FROM books WHERE title LIKE '%Foundation%';

-- Question 7
-- List all books that are out of stock (stock quantity of 0)
SELECT title, stock_quantity FROM books WHERE stock_quantity = 0;

-- TIER 2
-- Question 8
-- How many books does the store carry in total?
SELECT COUNT(*) FROM books;

-- Question 9
-- What is the average price of a book? (Round it to 2 decimal places.)
SELECT ROUND(AVG(price), 2) AS "average price" FROM books;

-- Question 10
-- What are the highest and lowest book prices in the store?
SELECT title, price FROM books WHERE price = (SELECT MAX(price) FROM books) OR price = (SELECT MIN(price) FROM books);

-- Question 11
-- How many books belong to each genre? Show the genre_id and the count.
SELECT genre_id, COUNT(*) FROM books GROUP BY genre_id;

-- Question 12
-- What is the total stock quantity held in each genre?
SELECT genre_id, SUM(stock_quantity) AS "in stock" FROM books GROUP BY genre_id;

-- Question 13
-- List only the genres that contain more than 3 books.
SELECT genre_id FROM books GROUP BY genre_id HAVING COUNT(*) > 3;

-- Question 14
-- For each order status (Completed, Shipped, etc.), count how many orders have it.
SELECT status, COUNT(*) FROM orders GROUP BY status;