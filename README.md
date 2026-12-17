📚 Book Store Management & Sales Analysis (SQL)


📌 Project Overview

This project models an end-to-end relational database for a retail bookstore using MySQL. It covers database schema design, referential integrity using Primary and Foreign Keys, data manipulation, and business-focused SQL queries to analyze sales performance, customer purchasing behavior, and inventory movement.

🗂️ Database Schema & ER Diagram

The database (bookstore_db) consists of 5 interconnected tables:
• books: Stores book catalog details (ISBN as Primary Key, TITLE, Author, Publisher, Genre, Price).
• Customers: Stores customer contact information (customer_id as Primary Key, name, email, phone).
• Orders: Tracks customer orders (order_id as Primary Key, customer_id as Foreign Key, status, order_date).
• Order_Details: Junction table linking orders to specific books (order_detail_id as Primary Key, order_id & ISBN as Foreign Keys, quantity, price_each).
• Employees: Tracks bookstore staff roles (employee_id as Primary Key, name, position).

🛠️ SQL Skills Demonstrated

• DDL & DML: CREATE DATABASE, CREATE TABLE, ALTER TABLE, INSERT INTO, UPDATE, DELETE
• Constraints & Keys: PRIMARY KEY, FOREIGN KEY, AUTO_INCREMENT, UNIQUE, NOT NULL, CHECK
• Filtering & Sorting: WHERE, IN, BETWEEN, IS NULL, ORDER BY, LIMIT
• Aggregations & Grouping: SUM(), AVG(), COUNT(), MONTH(), GROUP BY, HAVING
• Relational Analysis: INNER JOIN, LEFT JOIN, Subqueries
• Database Objects: CREATE VIEW

🔍 Key Analytical Queries & Sample Outputs


1. Identify Unsold Books (LEFT JOIN + IS NULL)

sql
SELECT 
    books.ISBN, 
    books.TITLE, 
    books.Author, 
    books.Price 
FROM books 
LEFT JOIN Order_Details ON books.ISBN = Order_Details.ISBN 
WHERE Order_Details.ISBN IS NULL;
Use code with caution.
Sample Output:

ISBN	TITLE	Author	Price
1013
	The White Tiger	Aravind Adiga	310
1017
	1984	George Orwell	280


2. High-Value Customers (Orders Exceeding ₹1,000 via Subquery)

sql
SELECT * 
FROM Customers 
WHERE customer_id IN (
    SELECT Orders.customer_id 
    FROM Orders 
    JOIN Order_Details ON Orders.order_id = Order_Details.order_id 
    GROUP BY Orders.order_id, Orders.customer_id 
    HAVING SUM(Order_Details.quantity * Order_Details.price_each) > 1000
);
Use code with caution.

3. View: Top 3 Highest-Value Orders

sql
CREATE VIEW Top_3_Orders AS 
SELECT 
    Orders.order_id, 
    SUM(Order_Details.quantity * Order_Details.price_each) AS Total_amount 
FROM Orders 
JOIN Order_Details ON Orders.order_id = Order_Details.order_id 
GROUP BY Orders.order_id 
ORDER BY Total_amount DESC 
LIMIT 3;

SELECT * FROM Top_3_Orders;
Use code with caution.

💡 Key Business Insights

• Top Revenue Month: June generated the highest net sales (₹3,344.00), driven by multi-item orders and repeat purchases.
• Dead Stock Identification: 2 out of 20 catalog titles (The White Tiger and 1984) recorded zero orders, highlighting candidates for promotional discounting.
• Order Fulfillment: 2 orders were cancelled out of 20 total transactions, making it critical to exclude 'Cancelled' statuses when calculating net revenue.

🚀 How to Run This Project

1. Download bookstore_management_sql.sql from this repository.
2. Open MySQL Workbench (or any MySQL client).
3. Run the script sequentially to create bookstore_db, populate all 5 tables, and execute the analytical queries.
