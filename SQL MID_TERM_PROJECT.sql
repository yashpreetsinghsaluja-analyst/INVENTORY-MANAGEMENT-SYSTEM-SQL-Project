CREATE DATABASE InventoryDB;
USE InventoryDB;
CREATE TABLE Supplier (
  supplier_id INT PRIMARY KEY,
  supplier_name VARCHAR(50),
  contact_no VARCHAR(15),
  city VARCHAR(30)
);

INSERT INTO Supplier VALUES
(1, 'TechTrade Pvt Ltd', '9876543210', 'Mumbai'),
(2, 'Global Imports', '9123456789', 'Delhi'),
(3, 'Prime Supply Co.', '9001122334', 'Chennai'),
(4, 'Metro Distributors', '9898989898', 'Bangalore'),
(5, 'Alpha Electronics', '9887766554', 'Pune'),
(6, 'Bright Solutions', '9755512345', 'Kolkata'),
(7, 'Vision Tech Ltd', '9123345566', 'Hyderabad'),
(8, 'NextGen Supply', '9778899001', 'Jaipur'),
(9, 'ElectroMart', '9312233445', 'Ahmedabad'),
(10, 'Urban Components', '9822233445', 'Indore'),
(11, 'SmartLink Distributors', '9776655443', 'Surat'),
(12, 'Orbit Supplies', '9845321678', 'Lucknow'),
(13, 'Nova Traders', '9789012345', 'Delhi'),
(14, 'Connect Systems', '9336677889', 'Chandigarh'),
(15, 'Skyline Imports', '9900112233', 'Goa');

select*from Supplier;

CREATE TABLE Product (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(50),
  category VARCHAR(30),
  unit_price DECIMAL(10,2),
  stock_quantity INT,
  supplier_id INT,
  FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

INSERT INTO Product VALUES
(101, 'Laptop', 'Electronics', 55000.00, 25, 1),
(102, 'Mouse', 'Accessories', 500.00, 180, 1),
(103, 'Keyboard', 'Accessories', 1200.00, 90, 2),
(104, 'Printer', 'Electronics', 8000.00, 12, 2),
(105, 'Monitor', 'Electronics', 12000.00, 20, 3),
(106, 'Webcam', 'Accessories', 2500.00, 40, 4),
(107, 'Router', 'Networking', 3500.00, 30, 5),
(108, 'USB Cable', 'Accessories', 150.00, 250, 6),
(109, 'External Hard Drive', 'Storage', 4500.00, 35, 7),
(110, 'SSD 512GB', 'Storage', 6500.00, 50, 8),
(111, 'Graphics Card', 'Electronics', 30000.00, 10, 9),
(112, 'RAM 16GB', 'Hardware', 6000.00, 45, 10),
(113, 'Power Bank', 'Accessories', 2000.00, 75, 11),
(114, 'Bluetooth Speaker', 'Audio', 3500.00, 60, 12),
(115, 'Headphones', 'Audio', 2800.00, 70, 13),
(116, 'Projector', 'Electronics', 25000.00, 8, 14),
(117, 'Smartwatch', 'Wearables', 7500.00, 25, 15),
(118, 'Tablet', 'Electronics', 18000.00, 15, 4),
(119, 'Wireless Charger', 'Accessories', 1200.00, 80, 5),
(120, 'Microphone', 'Audio', 4000.00, 30, 6);

select*from Product;

CREATE TABLE Customer (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(50),
  contact_no VARCHAR(15),
  city VARCHAR(30)
);

INSERT INTO Customer VALUES
(1, 'Rahul Sharma', '9877001122', 'Mumbai'),
(2, 'Ananya Verma', '9812233445', 'Pune'),
(3, 'Karan Mehta', '9822556677', 'Delhi'),
(4, 'Priya Singh', '9998877665', 'Bangalore'),
(5, 'Neha Patel', '9765123456', 'Ahmedabad'),
(6, 'Rohit Das', '9789012399', 'Kolkata'),
(7, 'Arjun Khanna', '9933445566', 'Chennai'),
(8, 'Simran Kaur', '9112233445', 'Chandigarh'),
(9, 'Vikram Joshi', '9223344556', 'Indore'),
(10, 'Sneha Nair', '9778899001', 'Hyderabad'),
(11, 'Mohit Kapoor', '9822334455', 'Jaipur'),
(12, 'Sanya Gupta', '9311122233', 'Lucknow'),
(13, 'Abhinav Rao', '9344556677', 'Delhi'),
(14, 'Tanya Bhatia', '9887766554', 'Goa'),
(15, 'Deepak Soni', '9900112233', 'Surat');

select*from Customer;

CREATE TABLE Purchase (
  purchase_id INT PRIMARY KEY,
  supplier_id INT,
  product_id INT,
  quantity INT,
  purchase_date DATE,
  FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id),
  FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Purchase VALUES
(1, 1, 101, 10, '2025-08-01'),
(2, 2, 103, 40, '2025-08-05'),
(3, 3, 105, 15, '2025-08-10'),
(4, 4, 106, 25, '2025-08-15'),
(5, 5, 107, 20, '2025-08-20'),
(6, 6, 108, 100, '2025-08-25'),
(7, 7, 109, 15, '2025-08-30'),
(8, 8, 110, 30, '2025-09-02'),
(9, 9, 111, 5, '2025-09-05'),
(10, 10, 112, 20, '2025-09-10'),
(11, 11, 113, 50, '2025-09-15'),
(12, 12, 114, 40, '2025-09-20'),
(13, 13, 115, 30, '2025-09-22'),
(14, 14, 116, 10, '2025-09-25'),
(15, 15, 117, 10, '2025-09-28'),
(16, 4, 118, 15, '2025-09-30'),
(17, 5, 119, 40, '2025-10-02'),
(18, 6, 120, 20, '2025-10-04'),
(19, 7, 111, 10, '2025-10-05'),
(20, 9, 107, 15, '2025-10-06');

select*from Purchase;

CREATE TABLE Sales (
  sale_id INT PRIMARY KEY,
  customer_id INT,
  product_id INT,
  quantity INT,
  sale_date DATE,
  FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
  FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Sales VALUES
(1, 1, 101, 2, '2025-09-20'),
(2, 2, 103, 5, '2025-09-25'),
(3, 3, 105, 3, '2025-09-27'),
(4, 4, 102, 15, '2025-09-28'),
(5, 5, 107, 3, '2025-09-30'),
(6, 6, 108, 20, '2025-10-01'),
(7, 7, 109, 5, '2025-10-02'),
(8, 8, 110, 7, '2025-10-03'),
(9, 9, 111, 2, '2025-10-04'),
(10, 10, 112, 4, '2025-10-05'),
(11, 11, 113, 10, '2025-10-05'),
(12, 12, 114, 6, '2025-10-06'),
(13, 13, 115, 8, '2025-10-06'),
(14, 14, 116, 2, '2025-10-07'),
(15, 15, 117, 4, '2025-10-07'),
(16, 1, 118, 3, '2025-10-07'),
(17, 2, 119, 12, '2025-10-07'),
(18, 3, 120, 5, '2025-10-07'),
(19, 4, 107, 4, '2025-10-07'),
(20, 5, 102, 25, '2025-10-07');

Select*from Sales;

#SQL Queries
#1
#Display all product details
SELECT * FROM Product;

#2
#Display supplier names and cities
SELECT supplier_name, city FROM Supplier;

#3
#All products under the category ‘Electronics’
SELECT product_name, unit_price, stock_quantity
FROM Product
WHERE category = 'Electronics';

#4
#All customers located in Delhi
SELECT customer_name, contact_no 
FROM Customer 
WHERE city = 'Delhi';

#5
#Show total number of products available in inventory
SELECT COUNT(product_id) AS total_products
FROM Product;

#6
#Find products that have less than 20 items in stock
SELECT product_name, stock_quantity 
FROM Product
WHERE stock_quantity < 20;

#7
#Retrieve product details and their supplier name
SELECT p.product_name, p.category, s.supplier_name
FROM Product p
JOIN Supplier s ON p.supplier_id = s.supplier_id;

#8
#Find total quantity purchased for each product
SELECT p.product_name, SUM(pr.quantity) AS total_purchased
FROM Product p
JOIN Purchase pr ON p.product_id = pr.product_id
GROUP BY p.product_name;

#9
#Find total quantity sold for each product
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM Product p
JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

#10
#Find total revenue generated from sales
SELECT SUM(p.unit_price * s.quantity) AS total_revenue
FROM Sales s
JOIN Product p ON s.product_id = p.product_id;

#11
#Find revenue per product
SELECT p.product_name, SUM(p.unit_price * s.quantity) AS revenue
FROM Product p
JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

#12
#Identify top 5 best-selling products
SELECT p.product_name, SUM(s.quantity) AS total_sold
FROM Product p
JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 5;

#13
#Find total purchases made from each supplier
SELECT s.supplier_name, SUM(pu.quantity) AS total_supplied
FROM Supplier s
JOIN Purchase pu ON s.supplier_id = pu.supplier_id
GROUP BY s.supplier_name
ORDER BY total_supplied DESC;

#14
#Monthly sales summary (Month-wise total revenue)
SELECT MONTH(s.sale_date) AS sale_month,
       SUM(p.unit_price * s.quantity) AS monthly_sales
FROM Sales s
JOIN Product p ON s.product_id = p.product_id
GROUP BY MONTH(s.sale_date)
ORDER BY sale_month;

#15
#Find customers who bought more than 10 items in total
SELECT c.customer_name, SUM(s.quantity) AS total_items
FROM Customer c
JOIN Sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_name
HAVING SUM(s.quantity) > 10;

#16
#Display the product, customer, and total amount for each sale
SELECT s.sale_id, c.customer_name, p.product_name, 
       s.quantity, (p.unit_price * s.quantity) AS total_amount, s.sale_date
FROM Sales s
JOIN Customer c ON s.customer_id = c.customer_id
JOIN Product p ON s.product_id = p.product_id;

#17
#Find total stock value of each product
SELECT product_name, stock_quantity, (unit_price * stock_quantity) AS total_value
FROM Product
ORDER BY total_value DESC;

#18
#Find supplier details for products priced above ₹10,000
SELECT s.supplier_name, p.product_name, p.unit_price
FROM Supplier s
JOIN Product p ON s.supplier_id = p.supplier_id
WHERE p.unit_price > 10000;

#19
#Find average price of products in each category
SELECT category, ROUND(AVG(unit_price),2) AS avg_price
FROM Product
GROUP BY category;

#20
#Display top 3 suppliers based on total purchase quantity
SELECT s.supplier_name, SUM(pu.quantity) AS total_supplied
FROM Supplier s
JOIN Purchase pu ON s.supplier_id = pu.supplier_id
GROUP BY s.supplier_name
ORDER BY total_supplied DESC
LIMIT 3;

#21
#Identify most popular product category by total sales
SELECT p.category, SUM(s.quantity) AS total_sold
FROM Product p
JOIN Sales s ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_sold DESC
LIMIT 1;

#22
#Find customers and total revenue they generated
SELECT c.customer_name, SUM(p.unit_price * s.quantity) AS total_revenue
FROM Customer c
JOIN Sales s ON c.customer_id = s.customer_id
JOIN Product p ON s.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_revenue DESC;