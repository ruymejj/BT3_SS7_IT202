CREATE DATABASE bai3_db;

USE bai3_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount DECIMAL(12,0) NOT NULL,
    payment_date DATE,

    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

INSERT INTO students(full_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Văn D'),
('Hoàng Thị E');

INSERT INTO payments(student_id, amount, payment_date) VALUES

-- Có mua năm 2024
(1,3000000,'2024-01-10'),
(1,5000000,'2024-03-15'),

(2,7000000,'2024-05-20'),

-- Chỉ mua năm 2023
(3,3000000,'2023-08-10'),

-- Chỉ mua năm 2025
(4,9000000,'2025-01-01');

SELECT s.student_id , s.full_name FROM students s 
WHERE NOT EXISTS(
	SELECT 1
    FROM payments p
    WHERE s.student_id = p.student_id
    AND YEAR(p.payment_date) = 2024);