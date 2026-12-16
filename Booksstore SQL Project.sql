create database bookstore;
use bookstore;
create table books
(ISBN int PRIMARY KEY,TITLE varchar(100) NOT NULL,Author varchar(100) NOT NULL, Publisher varchar(50),Genre varchar(50), Price int);

CREATE TABLE Customers (customer_id int PRIMARY KEY AUTO_INCREMENT, name VARCHAR(100) NOT NULL, email VARCHAR(100) UNIQUE NOT NULL, phone VARCHAR(15));

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);


CREATE TABLE Order_Details (
    order_id INT NOT NULL,
    ISBN INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_each DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (ISBN) REFERENCES Books(ISBN)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL
);

ALTER TABLE Employees
add column salary int;



INSERT INTO books (ISBN, TITLE, Author, Publisher, Genre, Price) VALUES
(1001, 'Atomic Habits', 'James Clear', 'Penguin Random House', 'Self-Help', 499),
(1002, 'The Psychology of Money', 'Morgan Housel', 'Jaico Publishing House', 'Finance', 599),
(1003, 'Ikigai', 'Hector Garcia', 'Penguin Random House', 'Self-Help', 350),
(1004, 'Deep Work', 'Cal Newport', 'Hachette India', 'Productivity', 450),
(1005, 'The Alchemist', 'Paulo Coelho', 'HarperCollins', 'Fiction', 299),
(1006, 'Sapiens', 'Yuval Noah Harari', 'Vintage Books', 'History', 799),
(1007, 'Clean Code', 'Robert C. Martin', 'Pearson', 'Technology', 650),
(1008, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Plata Publishing', 'Finance', 399),
(1009, 'The Silent Patient', 'Alex Michaelides', 'Orion Publishing', 'Thriller', 380),
(1010, 'Zero to One', 'Peter Thiel', 'Crown Business', 'Business', 550),
(1011, 'Thinking, Fast and Slow', 'Daniel Kahneman', 'Penguin Books', 'Psychology', 480),
(1012, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Universities Press', 'Biography', 250),
(1013, 'The White Tiger', 'Aravind Adiga', 'HarperCollins', 'Fiction', 310),
(1014, 'Data Science from Scratch', 'Joel Grus', 'O Reilly Media', 'Technology', 420),
(1015, 'The Subtle Art of Not Giving a F*ck', 'Mark Manson', 'HarperCollins', 'Self-Help', 320),
(1016, 'Python Crash Course', 'Eric Matthes', 'No Starch Press', 'Technology', 699),
(1017, '1984', 'George Orwell', 'Penguin Classics', 'Fiction', 280),
(1018, 'Shoe Dog', 'Phil Knight', 'Simon and Schuster', 'Biography', 510),
(1019, 'The Immortals of Meluha', 'Amish Tripathi', 'Westland Publications', 'Fiction', 340),
(1020, 'Storytelling with Data', 'Cole Nussbaumer Knaflic', 'Wiley', 'Technology', 460);


INSERT INTO Customers (name, email, phone) VALUES
('Aarav Sharma', 'aarav.sharma@email.com', '9820112233'),
('Priya Patel', 'priya.patel@email.com', '9820223344'),
('Rohan Deshmukh', 'rohan.deshmukh@email.com', '9820334455'),
('Ananya Nair', 'ananya.nair@email.com', '9820445566'),
('Vikram Joshi', 'vikram.joshi@email.com', '9820556677'),
('Sneha Kulkarni', 'sneha.kulkarni@email.com', '9820667788'),
('Aditya Verma', 'aditya.verma@email.com', '9820778899'),
('Kavya Iyer', 'kavya.iyer@email.com', '9820889900'),
('Siddharth Mehta', 'siddharth.mehta@email.com', '9820990011'),
('Neha Gupta', 'neha.gupta@email.com', '9821001122'),
('Arjun Reddy', 'arjun.reddy@email.com', '9821112233'),
('Pooja Malhotra', 'pooja.malhotra@email.com', '9821223344'),
('Rahul Kapoor', 'rahul.kapoor@email.com', '9821334455'),
('Meera Menon', 'meera.menon@email.com', '9821445566'),
('Karan Singh', 'karan.singh@email.com', '9821556677'),
('Divya Chatterjee', 'divya.chatterjee@email.com', '9821667788'),
('Nikhil Rao', 'nikhil.rao@email.com', '9821778899'),
('Tanvi Bansal', 'tanvi.bansal@email.com', '9821889900'),
('Varun Choudhary', 'varun.choudhary@email.com', '9821990011'),
('Isha Saxena', 'isha.saxena@email.com', '9822001122');

select * from Customers;
select * from books

INSERT INTO Orders (customer_id, status, order_date) VALUES
(1, 'Delivered', '2026-06-05'),
(2, 'Delivered', '2026-06-12'),
(3, 'Delivered', '2026-06-19'),
(1, 'Delivered', '2026-06-28'),
(4, 'Cancelled', '2026-07-03'),
(5, 'Delivered', '2026-07-10'),
(6, 'Delivered', '2026-07-18'),
(2, 'Delivered', '2026-07-27'),
(7, 'Delivered', '2026-08-04'),
(8, 'Delivered', '2026-08-11'),
(9, 'Shipped', '2026-08-19'),
(10, 'Delivered', '2026-08-25'),
(3, 'Delivered', '2026-09-02'),
(11, 'Cancelled', '2026-09-09'),
(12, 'Delivered', '2026-09-14'),
(13, 'Shipped', '2026-09-21'),
(14, 'Delivered', '2026-10-01'),
(15, 'Pending', '2026-10-08'),
(16, 'Shipped', '2026-10-15'),
(17, 'Pending', '2026-10-22');

select * from Customers;
select * from books;
select * from Orders;


INSERT INTO Order_Details (order_id, ISBN, quantity, price_each) VALUES
(1, 1001, 2, 499.00),
(1, 1003, 1, 350.00),
(2, 1002, 1, 599.00),
(3, 1005, 3, 299.00),
(4, 1001, 1, 499.00),
(5, 1004, 2, 450.00),
(6, 1007, 1, 650.00),
(7, 1008, 2, 399.00),
(8, 1002, 2, 599.00),
(9, 1010, 1, 550.00),
(10, 1012, 4, 250.00),
(11, 1006, 1, 799.00),
(12, 1014, 2, 420.00),
(13, 1009, 1, 380.00),
(14, 1011, 1, 480.00),
(15, 1015, 3, 320.00),
(16, 1016, 1, 699.00),
(17, 1018, 2, 510.00),
(18, 1019, 1, 340.00),
(19, 1020, 2, 460.00);

Select * from Order_Details;

INSERT INTO Employees (name, position) VALUES
('Rajesh Sawant', 'Store Manager'),
('Sunita Pawar', 'Assistant Manager'),
('Amitabh Gokhale', 'Senior Sales Associate'),
('Deepali Shinde', 'Sales Associate'),
('Manish Gaikwad', 'Sales Associate'),
('Swati Jadhav', 'Cashier'),
('Prashant Kadam', 'Cashier'),
('Nandini Bhosale', 'Inventory Manager'),
('Suresh Chavan', 'Inventory Clerk'),
('Rekha More', 'Customer Service'),
('Vikas Patil', 'Sales Associate'),
('Pallavi Thorat', 'Online Order Coordinator'),
('Ganesh Mane', 'Inventory Clerk'),
('Shruti Naik', 'Cashier'),
('Tejas Rane', 'Sales Associate'),
('Madhuri Kamble', 'Customer Service'),
('Omkar Salunkhe', 'Delivery Coordinator'),
('Komal Shetty', 'Marketing Executive'),
('Harish Hegde', 'Accounts Executive'),
('Sonali Dalvi', 'Shift Supervisor');
select * from Employees;


-- 1. List of books by a specific Publisher
SELECT * FROM books
WHERE Publisher = 'HarperCollins';


-- 2. Cancelled orders
SELECT * FROM Orders
WHERE status = 'Cancelled';

-- 3. Best-selling books (top 3 highest quantity ordered)
SELECT ISBN, quantity, price_each
FROM Order_Details
ORDER BY quantity DESC
LIMIT 3;

-- 4. Orders exceeding total value 1000
SELECT order_id, SUM(quantity * price_each) AS order_total
FROM Order_Details
GROUP BY order_id
HAVING order_total >= 1000;


-- 5. Average book price
SELECT AVG(Price) AS Average_Price
FROM books;

-- 8. Update book price using ISBN
UPDATE books
SET Price = 699
WHERE ISBN = 1002;


-- 11. Identify books that have never been ordered 
SELECT books.ISBN, books.TITLE, books.Author, books.Price
FROM books
LEFT JOIN Order_Details ON books.ISBN = Order_Details.ISBN
WHERE Order_Details.ISBN IS NULL;

-- VIEW to display Delivered Orders:
CREATE VIEW Display AS
SELECT Order_id, Status FROM Orders
WHERE Status="Delivered";
select * from Display
