create database student_management;
use student_management;

CREATE TABLE IF NOT EXISTS students(
    student_id int auto_increment PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

describe students;

select database();

INSERT INTO students
(first_name, last_name, email, phone, date_of_birth)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', '2002-05-15');

SELECT * FROM students;

INSERT INTO students
(first_name, last_name, email, phone, date_of_birth)
VALUES
('Priya', 'Patil', 'priya@gmail.com', '9876543211', '2001-08-20'),
('Amit', 'Deshmukh', 'amit@gmail.com', '9876543212', '2003-02-10'),
('Sneha', 'Kulkarni', 'sneha@gmail.com', '9876543213', '2002-11-25'),
('Rohan', 'Joshi', 'rohan@gmail.com', '9876543214', '2001-04-12');

SELECT * FROM students;

SELECT first_name, email FROM students;

SELECT * FROM students
WHERE email = 'priya@gmail.com';

SELECT * FROM students
WHERE date_of_birth > '2002-01-01';

SELECT * FROM students
WHERE last_name LIKE 'D%';

SELECT * FROM students
ORDER BY student_id DESC;

UPDATE students
SET phone = '9123456780'
WHERE student_id = 3;

SELECT * FROM students;

ALTER TABLE students
ADD address varchar(255);

UPDATE students
SET address = 'Nagpur, Maharashtra'
WHERE student_id = 4;

SELECT * FROM students;

INSERT INTO students
(first_name, last_name, email, phone, date_of_birth)
VALUES
('demo', 'user', 'xyz@gmail.com', '4445552221', '2003-01-01');

SELECT * FROM students;

DELETE FROM students
WHERE email = 'xyz@gmail.com';

SELECT * FROM students;

ALTER TABLE students
ADD gender VARCHAR(10);

SELECT * FROM students;

ALTER TABLE students
RENAME COLUMN phone TO phone_number;

SELECT first_name, last_name, phone_number, address
FROM students;







