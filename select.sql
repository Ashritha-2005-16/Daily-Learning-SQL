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

-- 1. Select all columns
SELECT * FROM students;

-- 2. Select specific columns
SELECT name, marks FROM students;

-- 3. Filter rows with WHERE
SELECT * FROM students WHERE marks > 80;

-- 4. Match a text value
SELECT * FROM students WHERE city = 'Chennai';

-- 5. Multiple conditions with AND
SELECT * FROM students WHERE city = 'Hyderabad' AND marks > 70;

-- 6. OR condition
SELECT * FROM students WHERE city = 'Chennai' OR city = 'Bangalore';

-- 7. Sort results with ORDER BY
SELECT * FROM students ORDER BY marks DESC;

-- 8. Rename a column with AS
SELECT name AS student_name, marks AS total_marks FROM students;
