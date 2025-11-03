-- 📌 Step 1: Create a new database
CREATE DATABASE sales_analysis;
USE sales_analysis;

-- 📌 Step 2: Create the tables

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 📌 Step 3: Insert sample data

INSERT INTO customers VALUES
(1, 'Aarav Mehta', 'Jaipur', 'Rajasthan', 'India'),
(2, 'Priya Sharma', 'Delhi', 'Delhi', 'India'),
(3, 'Rahul Gupta', 'Mumbai', 'Maharashtra', 'India'),
(4, 'Sneha Patel', 'Ahmedabad', 'Gujarat', 'India'),
(5, 'Vikram Singh', 'Chennai', 'Tamil Nadu', 'India'),
(6, 'Neha Verma', 'Kolkata', 'West Bengal', 'India'),
(7, 'Rohan Das', 'Pune', 'Maharashtra', 'India'),
(8, 'Ananya Joshi', 'Bangalore', 'Karnataka', 'India');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Smartphone', 'Electronics', 25000.00),
(103, 'Headphones', 'Accessories', 3000.00),
(104, 'Smartwatch', 'Accessories', 7000.00),
(105, 'Tablet', 'Electronics', 20000.00),
(106, 'Keyboard', 'Accessories', 1500.00),
(107, 'Mouse', 'Accessories', 1000.00),
(108, 'Monitor', 'Electronics', 12000.00);

INSERT INTO sales VALUES
(1, 1, 101, 2, '2025-01-15'),
(2, 2, 103, 3, '2025-02-12'),
(3, 3, 102, 1, '2025-02-20'),
(4, 4, 104, 4, '2025-03-10'),
(5, 5, 101, 1, '2025-03-18'),
(6, 6, 105, 2, '2025-04-05'),
(7, 7, 102, 2, '2025-04-22'),
(8, 8, 103, 5, '2025-05-14'),
(9, 1, 104, 1, '2025-05-30'),
(10, 2, 101, 3, '2025-06-09'),
(11, 3, 106, 4, '2025-06-20'),
(12, 4, 107, 5, '2025-07-10'),
(13, 5, 108, 2, '2025-07-15'),
(14, 6, 105, 1, '2025-08-03'),
(15, 7, 103, 6, '2025-08-20'),
(16, 8, 102, 2, '2025-09-05'),
(17, 1, 101, 1, '2025-09-22'),
(18, 2, 108, 2, '2025-10-01'),
(19, 3, 104, 3, '2025-10-15'),
(20, 4, 102, 2, '2025-10-20');

-- ✅ Data setup complete
-- --------------------------------------------------------------------
-- 📊 Step 4: Analytical Queries
-- --------------------------------------------------------------------

-- 1️⃣ Total Sales Revenue
SELECT 
    ROUND(SUM(p.price * s.quantity), 2) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id;

-- 2️⃣ Top 5 Best-Selling Products
SELECT 
    p.product_name,
    SUM(s.quantity) AS total_units_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 5;

-- 3️⃣ Total Sales per Customer
SELECT 
    c.customer_name,
    SUM(p.price * s.quantity) AS total_spent
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

-- 4️⃣ Monthly Sales Trend
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS month,
    SUM(p.price * s.quantity) AS monthly_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- 5️⃣ Sales by Product Category
SELECT 
    p.category,
    SUM(p.price * s.quantity) AS category_sales
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY category_sales DESC;

-- 6️⃣ Top Performing Cities by Revenue
SELECT 
    c.city,
    SUM(p.price * s.quantity) AS total_city_revenue
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.city
ORDER BY total_city_revenue DESC;

-- 7️⃣ Highest Revenue Generating Product
SELECT 
    p.product_name,
    SUM(p.price * s.quantity) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC
LIMIT 1;

-- 8️⃣ Average Order Value (AOV)
SELECT 
    ROUND(SUM(p.price * s.quantity) / COUNT(DISTINCT s.sale_id), 2) AS average_order_value
FROM sales s
JOIN products p ON s.product_id = p.product_id;

-- 9️⃣ Best Customer (By Total Spend)
SELECT 
    c.customer_name,
    SUM(p.price * s.quantity) AS total_spent
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 1;

-- 🔟 Category-Wise Product Count
SELECT 
    category, 
    COUNT(*) AS number_of_products 
FROM 
    sales_data 
GROUP BY 
    category 
LIMIT 0, 1000;



-- --------------------------------------------------------------------
-- ✅ End of Project
-- --------------------------------------------------------------------
