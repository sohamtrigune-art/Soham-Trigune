-- Assignment 1 - MySQL
-- Organization: SUNBEAM INFOTECH PVT. LTD.
-- Database: mern_web_db
-- Complete solution for Q1 to Q15
-- Run this script in MySQL Workbench.

-- Q1. Create and select database
CREATE DATABASE IF NOT EXISTS mern_web_db;
USE mern_web_db;

-- Recreate tables so the script can be run again without duplicate-table errors.
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;

-- Q1. Create departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(50) NOT NULL
);

-- Q1. Create users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_departments
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- Q2. Insert all departments using one multiple-row INSERT
INSERT INTO departments (department_id, department_name, location)
VALUES
    (1, 'IT', 'Pune'),
    (2, 'HR', 'Mumbai'),
    (3, 'Finance', 'Nashik'),
    (4, 'Marketing', 'Nagpur'),
    (5, 'Sales', 'Kolhapur');

-- Q2. Insert all users using one multiple-row INSERT
-- is_active is omitted so its DEFAULT TRUE value is applied.
INSERT INTO users
    (first_name, last_name, email, phone, city, role, department_id)
VALUES
    ('Rahul',  'Patil',     'rahul@example.com',  '9000000001', 'Pune',     'ADMIN', 1),
    ('Priya',  'Sharma',    'priya@example.com',  '9000000002', 'Mumbai',   'STAFF', 2),
    ('Amit',   'Deshmukh',  'amit@example.com',   '9000000003', 'Pune',     'STAFF', 1),
    ('Sneha',  'Joshi',     'sneha@example.com',  '9000000004', 'Nashik',   'STAFF', 3),
    ('Rohan',  'Shinde',    'rohan@example.com',  '9000000005', 'Mumbai',   'ADMIN', 2),
    ('Neha',   'Pawar',     'neha@example.com',   '9000000006', 'Pune',     'STAFF', 1),
    ('Akash',  'Kadam',     'akash@example.com',  '9000000007', 'Nagpur',   'STAFF', 4),
    ('Pooja',  'Jadhav',    'pooja@example.com',  '9000000008', 'Kolhapur', 'STAFF', 5),
    ('Aditya', 'More',      'aditya@example.com', '9000000009', 'Pune',     'STAFF', 1),
    ('Sakshi', 'Kulkarni',  'sakshi@example.com', '9000000010', 'Mumbai',   'ADMIN', 2);

-- Q3. Display all records from both tables
SELECT * FROM users;
SELECT * FROM departments;

-- Q4. Display first name, last name, email and phone of all users
SELECT first_name, last_name, email, phone
FROM users;

-- Q5. Display all users belonging to Pune
SELECT *
FROM users
WHERE city = 'Pune';

-- Q6. Display active STAFF members belonging to Pune
SELECT *
FROM users
WHERE city = 'Pune'
  AND role = 'STAFF'
  AND is_active = TRUE;

-- Q7. Display users belonging to either Mumbai or Nashik
SELECT *
FROM users
WHERE city IN ('Mumbai', 'Nashik');

-- Q8. Display all users in ascending order of first name
SELECT *
FROM users
ORDER BY first_name ASC;

-- Q9. Display the five most recently added users based on ID
SELECT *
FROM users
ORDER BY id DESC
LIMIT 5;

-- Q10. Display first name, last name and department name for each user
SELECT u.first_name, u.last_name, d.department_name
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id;

-- Q11. Display first name, last name and email of users in IT department
SELECT u.first_name, u.last_name, u.email
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id
WHERE d.department_name = 'IT';

-- Q12. Display first name, last name and department location
-- for users whose department is located in Mumbai
SELECT u.first_name, u.last_name, d.location
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id
WHERE d.location = 'Mumbai';

-- Q13. Display first name, last name and department name of ADMIN users
SELECT u.first_name, u.last_name, d.department_name
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id
WHERE u.role = 'ADMIN';

-- Q14. Display first name, last name, user city and department name
-- of all users belonging to Pune
SELECT u.first_name, u.last_name, u.city, d.department_name
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id
WHERE u.city = 'Pune';

-- Q15. Display all users with department names,
-- sorted alphabetically by department name
SELECT u.*, d.department_name
FROM users AS u
INNER JOIN departments AS d
    ON u.department_id = d.department_id
ORDER BY d.department_name ASC;
