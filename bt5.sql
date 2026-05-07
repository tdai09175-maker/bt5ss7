CREATE DATABASE course_platform;
USE course_platform;


CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    price DECIMAL(10,2)
);


INSERT INTO Courses (title, price) VALUES
('SQL Cơ Bản', 300000),
('Java Spring Boot', 550000),
('Frontend ReactJS', 450000),
('Python cho Data Analysis', 700000),
('UI/UX Design', 400000),
('NodeJS Backend', 500000),
('Machine Learning', 900000);

SELECT * FROM Courses;

select title,price, price-(select avg(price) from Courses) as price_different from Courses
