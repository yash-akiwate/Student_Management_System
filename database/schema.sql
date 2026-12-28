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

USE student_management;

SELECT COUNT(*) FROM students
AS total_students;

SELECT * FROM students;

SELECT 
    MIN(date_of_birth) AS earliest_dob,
    MAX(date_of_birth) AS latest_dob
FROM students;

UPDATE students
SET gender = 'male'
WHERE first_name IN ('Rahul', 'Amit', 'Rohan');

UPDATE students
SET gender = 'female'
WHERE first_name IN ('Priya', 'Sneha');

SELECT gender, COUNT(*) AS total_students 
FROM students
GROUP BY gender
HAVING COUNT(*) > 1;

SELECT COUNT(date_of_birth) 
FROM students;

CREATE TABLE IF NOT EXISTS teachers(
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;

DESCRIBE teachers;

INSERT INTO teachers
(first_name, last_name, email, phone)
VALUES
('Anil', 'Patil', 'anil@gmail.com', '9876543210'),
('Sneha', 'Joshi', 'sneha.teacher@gmail.com', '9876543211'),
('Rahul', 'Deshmukh', 'rahul.teacher@gmail.com', '9876543212');

SELECT * FROM teachers;

CREATE TABLE IF NOT EXISTS batches(
    batch_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_name VARCHAR(100) NOT NULL,
    teacher_id INT NOT NULL,
    start_date DATE,

    CONSTRAINT fk_batches_teacher
    FOREIGN KEY(teacher_id)
    REFERENCES teachers(teacher_id)
);

DESCRIBE batches;

SHOW CREATE TABLE batches;

INSERT INTO batches
(batch_name, teacher_id, start_date)
VALUES
('Python Morning', 1, '2026-01-10'),
('Python Evening', 1, '2026-01-15'),
('SQL Morning', 2, '2026-01-15'),
('Java Evening', 3, '2026-01-20');

SELECT * FROM batches;

/*INSERT INTO batches
(batch_name, teacher_id, start_date)
VALUES
('Invalid batch', 999, '2026-02-01');*/

INSERT INTO teachers
(first_name, last_name, email, phone)
VALUES
('Priya', 'Kulkarni', 'priyakul@gmail.com', '8293829183');

INSERT INTO batches
(batch_name, teacher_id, start_date)
VALUES
('C++ Weekend', 2, '2026-09-14');

SELECT COUNT(*) AS teacher_id_1_no_of_batches
FROM batches
WHERE teacher_id = 1;

/*INSERT INTO batches
(batch_name, teacher_id, start_date)
VALUES
('springboot', 888, '2026-08-17');*/

SELECT teacher_id, first_name, last_name
FROM teachers;








