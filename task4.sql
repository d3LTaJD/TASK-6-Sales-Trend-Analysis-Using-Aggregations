CREATE DATABASE IF NOT EXISTS salesdb;
USE salesdb;

-- 2. Create Table
DROP TABLE IF EXISTS online_sales;
CREATE TABLE online_sales (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    product_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL
);

-- 3. Insert Dummy Data (sample 20 rows – extend as needed)
INSERT INTO online_sales (order_id, order_date, product_id, amount) VALUES
(1, '2023-01-15', 101, 120.50),
(2, '2023-02-20', 103, 250.75),
(3, '2023-03-05', 104, 320.10),
(4, '2023-03-22', 105, 180.00),
(5, '2023-04-10', 106, 450.30),
(6, '2023-04-15', 101, 99.99),
(7, '2023-05-01', 102, 310.20),
(8, '2023-05-18', 107, 275.40),
(9, '2023-06-03', 110, 410.00),
(10, '2023-06-28', 108, 199.50),
(11, '2023-07-07', 103, 340.60),
(12, '2023-07-29', 109, 120.00),
(13, '2023-08-14', 101, 89.90),
(14, '2023-09-05', 104, 155.25),
(15, '2023-10-21', 106, 420.70),
(16, '2023-11-10', 108, 315.00),
(17, '2023-12-02', 102, 250.30),
(18, '2024-01-16', 110, 399.99),
(19, '2024-02-20', 105, 280.40),
(20, '2024-03-11', 107, 310.25);


-- Sales Trend Analysis Task (MySQL)
-- Table: online_sales (order_date, amount, product_id, order_id)

-- 1. Monthly Revenue and Order Volume
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS monthly_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

-- 2. Limit to a specific year (example: 2024)
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS monthly_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE YEAR(order_date) = 2024
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY month;

-- 3. Top 3 months by sales across all years
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS monthly_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY monthly_revenue DESC
LIMIT 3;
