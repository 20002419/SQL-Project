-- Create database
CREATE DATABASE fitness_db;
USE fitness_db;

-- Table 1: Members
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    join_date DATE
);

-- Table 2: Membership Types
CREATE TABLE memberships (
    membership_id INT AUTO_INCREMENT PRIMARY KEY,
    membership_name VARCHAR(50),
    price DECIMAL(10,2)
);

-- Table 3: Payments
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    membership_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (membership_id) REFERENCES memberships(membership_id)
);

-- Table 4: Classes
CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(50),
    trainer VARCHAR(50),
    class_date DATE
);

-- Insert sample members
INSERT INTO members (full_name, email, join_date) VALUES
('Alice Johnson', 'alice@example.com', '2024-01-10'),
('Bob Smith', 'bob@example.com', '2024-02-05'),
('Mili Rahman', 'mili@example.com', '2024-03-12');

-- Insert membership types
INSERT INTO memberships (membership_name, price) VALUES
('Basic', 19.99),
('Premium', 29.99),
('VIP', 49.99);

-- Insert payments
INSERT INTO payments (member_id, membership_id, payment_date, amount) VALUES
(1, 2, '2024-03-01', 29.99),
(2, 1, '2024-03-10', 19.99),
(3, 3, '2024-03-15', 49.99);

-- Insert classes
INSERT INTO classes (class_name, trainer, class_date) VALUES
('Yoga', 'Sarah', '2024-03-20'),
('HIIT', 'John', '2024-03-22'),
('Zumba', 'Emily', '2024-03-25');

-- Useful Queries

-- 1. Show all members
SELECT * FROM members;

-- 2. Show all membership types
SELECT * FROM memberships;

-- 3. Join members with payments
SELECT m.full_name, p.amount, p.payment_date
FROM members m
JOIN payments p ON m.member_id = p.member_id;

-- 4. Count total members
SELECT COUNT(*) AS total_members FROM members;

-- 5. Find members who paid more than £20
SELECT * FROM payments WHERE amount > 20;

-- 6. List classes ordered by date
SELECT * FROM classes ORDER BY class_date;

-- 7. Total income from payments
SELECT SUM(amount) AS total_income FROM payments;

-- 8. Members who joined after Feb 2024
SELECT * FROM members WHERE join_date > '2024-02-01';

-- 9. Most expensive membership
SELECT * FROM memberships ORDER BY price DESC LIMIT 1;

-- 10. Member + Membership + Payment
SELECT m.full_name, mb.membership_name, p.amount
FROM payments p
JOIN members m ON p.member_id = m.member_id
JOIN memberships mb ON p.membership_id = mb.membership_id;
