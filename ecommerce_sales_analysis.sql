-- =========================================================
-- E-COMMERCE SALES ANALYSIS | MySQL 8.0+
-- Portfolio practice project
-- Dataset: 30 order records (Jan-Mar 2026)
-- Revenue convention: Delivered orders only are treated as sales.
-- =========================================================

CREATE DATABASE IF NOT EXISTS ecommerce_sales_analysis;
USE ecommerce_sales_analysis;

-- 1. Create the raw/staging table
DROP TABLE IF EXISTS ecommerce_orders;

CREATE TABLE ecommerce_orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    customer_name VARCHAR(100),
    city VARCHAR(100),
    category VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50)
);

-- 2. Load the sample dataset
INSERT INTO ecommerce_orders (
    order_id, order_date, customer_id, customer_name, city,
    category, product_name, quantity, unit_price,
    payment_method, order_status
) VALUES
(1001, '2026-01-03', 'C001', 'Aarav Sharma', 'Meerut', 'Electronics', 'Wireless Mouse', 2, 499, 'UPI', 'Delivered'),
(1002, '2026-01-04', 'C002', 'Priya Verma', 'Delhi', 'Fashion', 'Cotton T-Shirt', 3, 399, 'Card', 'Delivered'),
(1003, '2026-01-05', 'C003', 'Rahul Singh', 'Noida', 'Home', 'Water Bottle', 1, 299, 'Cash', 'Delivered'),
(1004, '2026-01-06', 'C004', 'Neha Gupta', 'Meerut', 'Electronics', 'Keyboard', 1, 899, 'UPI', 'Cancelled'),
(1005, '2026-01-08', 'C005', 'Aman Khan', 'Ghaziabad', 'Fashion', 'Jeans', 2, 1199, 'Card', 'Delivered'),
(1006, '2026-01-10', 'C001', 'Aarav Sharma', 'Meerut', 'Home', 'Desk Lamp', 1, 699, 'UPI', 'Delivered'),
(1007, '2026-01-12', 'C006', 'Simran Kaur', 'Delhi', 'Beauty', 'Face Wash', 2, 249, 'Cash', 'Returned'),
(1008, '2026-01-14', 'C007', 'Mohit Jain', 'Noida', 'Electronics', 'Headphones', 1, 1499, 'UPI', 'Delivered'),
(1009, '2026-01-16', 'C008', 'Isha Malik', 'Meerut', 'Fashion', 'Kurti', 2, 799, 'Card', 'Delivered'),
(1010, '2026-01-18', 'C002', 'Priya Verma', 'Delhi', 'Home', 'Bedsheet', 1, 999, 'UPI', 'Delivered'),
(1011, '2026-01-20', 'C009', 'Karan Yadav', 'Hapur', 'Electronics', 'Power Bank', 2, 899, 'Cash', 'Delivered'),
(1012, '2026-01-22', 'C010', 'Pooja Das', 'Noida', 'Beauty', 'Shampoo', 3, 349, 'UPI', 'Delivered'),
(1013, '2026-01-24', 'C003', 'Rahul Singh', 'Noida', 'Fashion', 'Sports Shoes', 1, 1799, 'Card', 'Cancelled'),
(1014, '2026-01-26', 'C005', 'Aman Khan', 'Ghaziabad', 'Home', 'Wall Clock', 1, 599, 'UPI', 'Delivered'),
(1015, '2026-01-28', 'C006', 'Simran Kaur', 'Delhi', 'Electronics', 'USB Cable', 4, 199, 'Cash', 'Delivered'),
(1016, '2026-02-02', 'C011', 'Riya Ahmed', 'Meerut', 'Beauty', 'Moisturizer', 2, 499, 'UPI', 'Delivered'),
(1017, '2026-02-04', 'C007', 'Mohit Jain', 'Noida', 'Home', 'Pillow', 2, 399, 'Card', 'Delivered'),
(1018, '2026-02-06', 'C008', 'Isha Malik', 'Meerut', 'Electronics', 'Bluetooth Speaker', 1, 1299, 'UPI', 'Returned'),
(1019, '2026-02-08', 'C009', 'Karan Yadav', 'Hapur', 'Fashion', 'Hoodie', 1, 999, 'Cash', 'Delivered'),
(1020, '2026-02-10', 'C010', 'Pooja Das', 'Noida', 'Home', 'Storage Box', 3, 299, 'UPI', 'Delivered'),
(1021, '2026-02-12', 'C001', 'Aarav Sharma', 'Meerut', 'Beauty', 'Sunscreen', 1, 599, 'Card', 'Delivered'),
(1022, '2026-02-14', 'C004', 'Neha Gupta', 'Meerut', 'Fashion', 'Handbag', 1, 1499, 'UPI', 'Delivered'),
(1023, '2026-02-16', 'C011', 'Riya Ahmed', 'Meerut', 'Electronics', 'Webcam', 1, 1899, 'Card', 'Delivered'),
(1024, '2026-02-18', 'C002', 'Priya Verma', 'Delhi', 'Beauty', 'Lip Balm', 2, 199, 'Cash', 'Delivered'),
(1025, '2026-02-20', 'C005', 'Aman Khan', 'Ghaziabad', 'Electronics', 'Smart Watch', 1, 2499, 'UPI', 'Delivered'),
(1026, '2026-02-22', 'C003', 'Rahul Singh', 'Noida', 'Home', 'Curtains', 2, 899, 'Card', 'Delivered'),
(1027, '2026-02-24', 'C006', 'Simran Kaur', 'Delhi', 'Fashion', 'Scarf', 2, 299, 'UPI', 'Cancelled'),
(1028, '2026-02-26', 'C010', 'Pooja Das', 'Noida', 'Electronics', 'Charger', 2, 399, 'Cash', 'Delivered'),
(1029, '2026-02-28', 'C008', 'Isha Malik', 'Meerut', 'Beauty', 'Body Lotion', 1, 449, 'UPI', 'Delivered'),
(1030, '2026-03-02', 'C009', 'Karan Yadav', 'Hapur', 'Home', 'Lunch Box', 2, 349, 'Card', 'Delivered');


-- 3. Create normalized customer and order tables for JOIN analysis
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);

INSERT INTO customers (customer_id, customer_name, city)
SELECT DISTINCT customer_id, customer_name, city
FROM ecommerce_orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id VARCHAR(10),
    category VARCHAR(100),
    product_name VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(10,2),
    payment_method VARCHAR(50),
    order_status VARCHAR(50),
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (
    order_id, order_date, customer_id, category, product_name,
    quantity, unit_price, payment_method, order_status
)
SELECT
    order_id, order_date, customer_id, category, product_name,
    quantity, unit_price, payment_method, order_status
FROM ecommerce_orders;

-- =========================================================
-- LEVEL 1: BASIC SQL
-- =========================================================

-- Q1. Display all delivered orders.
SELECT *
FROM ecommerce_orders
WHERE order_status = 'Delivered';

-- Q2. Show customer names and cities for Meerut or Noida.
SELECT DISTINCT customer_name, city
FROM ecommerce_orders
WHERE city IN ('Meerut', 'Noida');

-- Q3. Find products with a unit price between 500 and 1500.
SELECT product_name, category, unit_price
FROM ecommerce_orders
WHERE unit_price BETWEEN 500 AND 1500;

-- Q4. Find delivered orders from the Electronics category.
SELECT *
FROM ecommerce_orders
WHERE category = 'Electronics'
  AND order_status = 'Delivered';

-- Q5. Find customers whose name starts with A OR who live in Delhi.
-- Sort newest orders first.
SELECT customer_name, city, order_date
FROM ecommerce_orders
WHERE customer_name LIKE 'A%'
   OR city = 'Delhi'
ORDER BY order_date DESC;

-- =========================================================
-- LEVEL 2: INTERMEDIATE SQL
-- =========================================================

-- Q6. Calculate delivered revenue by category.
-- Show only categories with revenue greater than 2000.
SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue
FROM ecommerce_orders
WHERE order_status = 'Delivered'
GROUP BY category
HAVING SUM(quantity * unit_price) > 2000
ORDER BY total_revenue DESC;

-- Q7. Count all order records by payment method.
SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- Q8. Classify each order's value as Low, Medium, or High.
SELECT
    order_id,
    product_name,
    quantity * unit_price AS order_value,
    CASE
        WHEN quantity * unit_price < 500 THEN 'Low'
        WHEN quantity * unit_price <= 1500 THEN 'Medium'
        ELSE 'High'
    END AS value_category
FROM ecommerce_orders;

-- Q9. Find customers with more than one delivered order.
SELECT
    customer_id,
    customer_name,
    COUNT(*) AS delivered_orders
FROM ecommerce_orders
WHERE order_status = 'Delivered'
GROUP BY customer_id, customer_name
HAVING COUNT(*) > 1
ORDER BY delivered_orders DESC;

-- Q10. Calculate delivered sales by city and classify each city.
SELECT
    city,
    SUM(CASE
            WHEN order_status = 'Delivered'
            THEN quantity * unit_price
            ELSE 0
        END) AS total_sales,
    CASE
        WHEN SUM(CASE WHEN order_status = 'Delivered'
                      THEN quantity * unit_price ELSE 0 END) > 5000
            THEN 'High Sales'
        WHEN SUM(CASE WHEN order_status = 'Delivered'
                      THEN quantity * unit_price ELSE 0 END) >= 2000
            THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_category
FROM ecommerce_orders
GROUP BY city
ORDER BY total_sales DESC;

-- =========================================================
-- LEVEL 3: ADVANCED SQL (JOIN, CTE, WINDOW FUNCTION)
-- =========================================================

-- Q11. Join customers and orders to show delivered order details.
SELECT
    c.customer_name,
    c.city,
    o.product_name,
    o.quantity,
    o.unit_price,
    o.quantity * o.unit_price AS revenue
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
ORDER BY revenue DESC;

-- Q12. Show each customer's delivered order count and total sales.
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS delivered_orders,
    SUM(o.quantity * o.unit_price) AS total_sales
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;

-- Q13. Use a CTE and CASE to classify customers by delivered sales.
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.quantity * o.unit_price) AS total_sales
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_id,
    customer_name,
    total_sales,
    CASE
        WHEN total_sales < 1000 THEN 'Low Value'
        WHEN total_sales <= 3000 THEN 'Medium Value'
        ELSE 'High Value'
    END AS customer_segment
FROM customer_sales
ORDER BY total_sales DESC;

-- Q14. Use a CTE and JOIN to find the top 3 cities by delivered sales.
WITH city_sales AS (
    SELECT
        c.city,
        SUM(o.quantity * o.unit_price) AS total_sales
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.city
)
SELECT city, total_sales
FROM city_sales
ORDER BY total_sales DESC
LIMIT 3;

-- Q15. Rank the top 2 products within each category by delivered revenue.
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(quantity * unit_price) AS total_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY category, product_name
),
product_ranking AS (
    SELECT
        category,
        product_name,
        total_revenue,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM product_sales
)
SELECT category, product_name, total_revenue, product_rank
FROM product_ranking
WHERE product_rank <= 2
ORDER BY category, product_rank, product_name;

-- End of project queries.
