# 📊 Sales Trend Analysis (MySQL) – Internship Task 6

## 📌 Objective
Analyze **monthly revenue** and **order volume** from sales data using SQL aggregations.

## 🛠 Tools & Technologies
- **Database:** MySQL 8.x  
- **Dataset:** `online_sales` (dummy data generated for 2023–2024)  
- **Concepts Covered:**  
  - `GROUP BY` (Year/Month)  
  - Aggregate functions (`SUM`, `COUNT`)  
  - Filtering with `WHERE`  
  - Sorting with `ORDER BY`  
  - Limiting results with `LIMIT`  

---

## 📂 Dataset
Table: **`online_sales`**

| Column      | Type         | Description                        |
|-------------|-------------|------------------------------------|
| `order_id`  | INT (PK)    | Unique identifier for each order   |
| `order_date`| DATE        | Date of the order                  |
| `product_id`| INT         | Product identifier                 |
| `amount`    | DECIMAL(10,2)| Order amount in USD               |

---

## 🗄️ SQL Script (Steps)

1. **Create Database & Table**
   ```sql
   CREATE DATABASE IF NOT EXISTS salesdb;
   USE salesdb;

   CREATE TABLE online_sales (
       order_id INT PRIMARY KEY,
       order_date DATE NOT NULL,
       product_id INT NOT NULL,
       amount DECIMAL(10,2) NOT NULL
   );
