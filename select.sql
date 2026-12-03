-- SQL SELECT Query Practice

-- ---------- Setup: create a sample table ----------
CREATE TABLE students (
    id      INT PRIMARY KEY,
    name    VARCHAR(50),
    city    VARCHAR(50),
    marks   INT
);

INSERT INTO students (id, name, city, marks) VALUES
(1, 'Arun',   'Chennai',   85),
(2, 'Divya',  'Hyderabad', 92),
(3, 'Karthik','Chennai',   70),
(4, 'Sneha',  'Bangalore', 88),
(5, 'Ravi',   'Hyderabad', 65);

-- ---------- SELECT examples ----------

-- SQL SELECT Practice (11 queries)
-- Date: 02 Dec 2026
--
-- Tables used (assumed):
--   employees (id, name, salary)             -- salary is monthly
--   customers (id, name, city)
--   products  (id, name, category, price)
--   Products  (product_id, low_fats, recyclable)  -- LeetCode table

-- 1. All employees
SELECT * FROM employees;

-- 2. Only names and salaries
SELECT name, salary FROM employees;

-- 3. Rename columns with AS
SELECT name AS employee_name, salary AS monthly_salary
FROM employees;

-- 4. Distinct customer cities
SELECT DISTINCT city FROM customers;

-- 5. Yearly salary from monthly salary
SELECT name, salary * 12 AS yearly_salary
FROM employees;

-- 6. Distinct pairs of category and price
SELECT DISTINCT category, price FROM products;

-- 7. Join name and city into one text column
SELECT CONCAT(name, ' - ', city) AS name_city
FROM customers;

-- 8. Product price with 18 percent tax
SELECT name, price, price * 1.18 AS price_with_tax
FROM products;

-- 9. Constant label column beside each product
SELECT name, 'Product' AS label
FROM products;

-- 10. One query using every clause from SELECT to LIMIT
SELECT category, COUNT(*) AS total_products, AVG(price) AS avg_price
FROM products
WHERE price > 100
GROUP BY category
HAVING COUNT(*) > 1
ORDER BY avg_price DESC
LIMIT 5;



