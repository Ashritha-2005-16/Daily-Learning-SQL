==================== SQL DAY 02: WHERE CLAUSE ====================
 Date: 07 Dec 2026

 WHERE: Used to filter records based on specified conditions.
Concepts:
Comparison operators: =, !=, >, <, >=, <=
Logical operators: AND, OR, NOT, BETWEEN, NOT BETWEEN, IN, IS NULL


==================== CREATE TABLE: EMPLOYEES ====================

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    hire_date DATE,
    dept_id INT
);


==================== INSERT VALUES ====================

INSERT INTO employees VALUES
(1, 'Anu', 45000, 'Hyderabad', '2025-06-10', 1),
(2, 'Rahul', 70000, 'Mumbai', '2023-08-12', 1),
(3, 'Priya', 80000, 'Bangalore', '2025-03-15', 2),
(4, 'Ravi', 90000, 'Chennai', '2024-05-20', 3),
(5, 'Raju', 30000, 'Delhi', '2025-01-10', 1);


==================== CREATE TABLE: PRODUCTS ====================

CREATE TABLE products (
    id INT PRIMARY KEY,
    category VARCHAR(50),
    price INT,
    deliver VARCHAR(50)
);


==================== INSERT VALUES ====================

INSERT INTO products VALUES
(1, 'Clothes', 400, 'cancelled'),
(2, 'Earphones', 300, 'delivered'),
(3, 'Charger', 700, 'cancelled'),
(4, 'Speaker', 2000, 'delivered'),
(5, 'Watch', 4000, 'pending'),
(6, 'Mobile', 6000, 'delivered');


==================== 1. SALARY ABOVE 60000 ====================

Real-time: HR identifies employees earning above 60000.

SELECT name, salary
FROM employees
WHERE salary > 60000;

Output: Rahul, Priya, Ravi


 ==================== 2. CUSTOMERS FROM HYDERABAD ====================
 Real-time: Filter users eligible for Hyderabad-specific offers.
 Using employees as sample user data.

SELECT name, city
FROM employees
WHERE city = 'Hyderabad';

Output: Anu


==================== 3. DELIVERED ORDERS ====================

 Real-time: Amazon displays successfully delivered products.

SELECT *
FROM products
WHERE deliver = 'delivered';

Output: Earphones, Speaker, Mobile


 ==================== 4. PRODUCTS UNDER 1000 ====================

Real-time: Flipkart applies a price filter under Rs.1000.

SELECT category, price
FROM products
WHERE price < 1000;

Output: Clothes, Earphones, Charger

==================== 5. SALARY BETWEEN 40000 AND 80000 ====================

Real-time: HR filters employees within a salary range.

SELECT name, salary
FROM employees
WHERE salary BETWEEN 40000 AND 80000;

Output: Anu, Rahul, Priya
BETWEEN includes both boundary values.


==================== 6. CITY IN A LIST OF THREE ====================

Real-time: Zomato launches offers in three cities.

SELECT name, city
FROM employees
WHERE city IN ('Hyderabad', 'Bangalore', 'Chennai');

Output: Anu, Priya, Ravi


==================== 7. HIRING DATE AND DEPARTMENT ====================

Real-time: An IT company identifies recently hired
department 1 employees for training.

SELECT name, hire_date, dept_id
FROM employees
WHERE hire_date > '2024-01-01'
AND dept_id = 1;

Output: Anu, Raju


==================== 8. ORDERS NOT CANCELLED ====================

Real-time: Swiggy displays all non-cancelled orders.

SELECT *
FROM products
WHERE deliver != 'cancelled';

Output: Earphones, Speaker, Watch, Mobile


==================== 9. COMBINE AND AND OR ====================

Real-time: A company provides bonuses to employees
in department 1 or 2 earning between 60000 and 100000.

Query:

SELECT name, salary
FROM employees
WHERE (dept_id = 1 OR dept_id = 2)
AND salary BETWEEN 60000 AND 100000;

Output: Rahul, Priya


==================== 10. PRODUCTS OUTSIDE TWO PRICE RANGES ====================

Real-time: Amazon identifies products outside
two promotional price ranges.

SELECT category, price
FROM products
WHERE price NOT BETWEEN 500 AND 1000
AND price NOT BETWEEN 3000 AND 5000;

Output: Clothes, Earphones, Speaker, Mobile
