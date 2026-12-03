LeetCode 1757: Recyclable and Low Fat Products
Difficulty: Easy
Date: 02 Dec 2026

Table: Products
product_id (int), low_fats (enum 'Y'/'N'), recyclable (enum 'Y'/'N')
Task: Find the ids of products that are both low fat and recyclable.


 ==================== REAL-TIME EXAMPLE: Supermarket ====================
 Story: A supermarket is making an "Eco Healthy" shelf.
 Only products that are BOTH low fat AND recyclable can go on it.

  ==================== CREATE TABLE ==============================

CREATE TABLE supermarket_products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(50),
    low_fats      ENUM('Y', 'N'),
    recyclable    ENUM('Y', 'N')
);

============================INSERT VALUES =======================
INSERT INTO supermarket_products VALUES
(1, 'Toned Milk',      'Y', 'Y'),
(2, 'Potato Chips',    'N', 'Y'),
(3, 'Oats',            'Y', 'Y'),
(4, 'Butter',          'N', 'N'),
(5, 'Low Fat Yogurt',  'Y', 'N'),
(6, 'Brown Bread',     'Y', 'Y');

============SQL QUERY ================================
SELECT product_id
FROM supermarket_products
WHERE low_fats = 'Y' AND recyclable = 'Y';

-- Output:
-- product_id |
-- 1          |
-- 3          |

