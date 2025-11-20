-- Student Course Registration System SQL Script

CREATE DATABASE student_course_db;
USE student_course_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    duration_months INT
);

CREATE TABLE registrations (
    reg_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    reg_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students(student_name, email) VALUES
('Arun', 'arun@mail.com'),
('Priya', 'priya@mail.com');

INSERT INTO courses(course_name, duration_months) VALUES
('Data Analytics', 3),
('Java Full Stack', 4);

INSERT INTO registrations(student_id, course_id, reg_date) VALUES
(1, 1, '2024-01-05'),
(2, 2, '2024-01-10');

SELECT s.student_name, c.course_name, r.reg_date
FROM registrations r
JOIN students s ON r.student_id = s.student_id
JOIN courses c ON r.course_id = c.course_id;
