-- ONLINE RETAIL APPLICATION DATABASE PROJECT

-- 1. Create fresh database
DROP DATABASE IF EXISTS online_retail_db;

CREATE DATABASE online_retail_db;

USE online_retail_db;


-- 2. Create Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);


-- 3. Create Categories Table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);


-- 4. Create Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    price DECIMAL(10,2),
    stock_quantity INT,
    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);


-- 5. Create Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- 6. Create Order Items Table
CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- 7. Create Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);


-- 8. Insert Customers
INSERT INTO customers
(customer_name, email, phone, city)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', 'Hyderabad'),
('Priya', 'priya@gmail.com', '9876543211', 'Vijayawada'),
('Kiran', 'kiran@gmail.com', '9876543212', 'Kadapa'),
('Sneha', 'sneha@gmail.com', '9876543213', 'Bangalore'),
('Arjun', 'arjun@gmail.com', '9876543214', 'Chennai');


-- 9. Insert Categories
INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances'),
('Accessories');


-- 10. Insert Products
INSERT INTO products
(product_name, category_id, price, stock_quantity)
VALUES
('Laptop', 1, 55000, 10),
('Mobile Phone', 1, 25000, 15),
('T-Shirt', 2, 800, 50),
('SQL Book', 3, 500, 30),
('Headphones', 5, 1500, 20);


-- 11. Insert Orders
INSERT INTO orders
(customer_id, order_date, total_amount, order_status)
VALUES
(1, '2026-12-01', 55000, 'Delivered'),
(2, '2026-12-02', 25000, 'Shipped'),
(3, '2026-12-03', 1600, 'Delivered'),
(4, '2026-12-04', 500, 'Pending'),
(5, '2026-12-05', 1500, 'Delivered');


-- 12. Insert Order Items
INSERT INTO order_items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1, 1, 1, 55000, 55000),
(2, 2, 1, 25000, 25000),
(3, 3, 2, 800, 1600),
(4, 4, 1, 500, 500),
(5, 5, 1, 1500, 1500);


-- 13. Insert Payments
INSERT INTO payments
(order_id, payment_date, payment_method, payment_status)
VALUES
(1, '2026-12-01', 'UPI', 'Paid'),
(2, '2026-12-02', 'Credit Card', 'Paid'),
(3, '2026-12-03', 'Cash', 'Paid'),
(4, '2026-12-04', 'UPI', 'Pending'),
(5, '2026-12-05', 'Debit Card', 'Paid');


-- 14. Display All Customers
SELECT * FROM customers;


-- 15. Display All Categories
SELECT * FROM categories;


-- 16. Display All Products
SELECT * FROM products;


-- 17. Display All Orders
SELECT * FROM orders;


-- 18. Display All Order Items
SELECT * FROM order_items;


-- 19. Display All Payments
SELECT * FROM payments;


-- 20. Customer Order Details
SELECT
c.customer_name,
o.order_id,
o.order_date,
o.total_amount,
o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;


-- 21. Product Details with Category
SELECT
p.product_name,
c.category_name,
p.price,
p.stock_quantity
FROM products p
JOIN categories c
ON p.category_id = c.category_id;


-- 22. Order Details with Product Names
SELECT
o.order_id,
p.product_name,
oi.quantity,
oi.unit_price,
oi.subtotal
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
JOIN products p
ON oi.product_id = p.product_id;


-- 23. Products Above 1000
SELECT *
FROM products
WHERE price > 1000;


-- 24. Total Customers
SELECT COUNT(*) AS total_customers
FROM customers;


-- 25. Total Products
SELECT COUNT(*) AS total_products
FROM products;


-- 26. Total Sales
SELECT SUM(total_amount) AS total_sales
FROM orders;


-- 27. Highest Product Price
SELECT MAX(price) AS highest_price
FROM products;


-- 28. Average Product Price
SELECT AVG(price) AS average_price
FROM products;


-- 29. Display Paid Payments
SELECT *
FROM payments
WHERE payment_status = 'Paid';


-- 30. Customer Order Count
SELECT
c.customer_name,
COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 31. Update Product Stock
UPDATE products
SET stock_quantity = 25
WHERE product_id = 1;


-- 32. Display Low Stock Products
SELECT *
FROM products
WHERE stock_quantity < 15;


-- 33. Display Orders in Descending Order
SELECT *
FROM orders
ORDER BY total_amount DESC;


-- 34. Display Pending Orders
SELECT *
FROM orders
WHERE order_status = 'Pending';


-- 35. Display Customer City
SELECT customer_name, city
FROM customers;


-- 36. Total Quantity Sold
SELECT SUM(quantity) AS total_quantity_sold
FROM order_items;


-- 37. Payment Method Details
SELECT payment_method, COUNT(*) AS total_payments
FROM payments
GROUP BY payment_method;