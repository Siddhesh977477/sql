
-- SQL Project: Student Course Management System (Full Version)

CREATE TABLE Students (
  student_id INT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(50),
  department VARCHAR(30)
);

CREATE TABLE Courses (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(100),
  credits INT
);

CREATE TABLE Enrollment (
  enroll_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  semester VARCHAR(10),
  grade CHAR(2),
  FOREIGN KEY (student_id) REFERENCES Students(student_id),
  FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Amit Sharma', 'amit@example.com', 'CSE'),
(2, 'Priya Mehta', 'priya@example.com', 'ECE'),
(3, 'Rohit Jain', 'rohit@example.com', 'IT');

INSERT INTO Courses VALUES
(101, 'Data Structures', 4),
(102, 'Database Management Systems', 3),
(103, 'Operating Systems', 4);

INSERT INTO Enrollment VALUES
(1, 1, 101, 'Sem1', 'A'),
(2, 1, 102, 'Sem1', 'B'),
(3, 2, 101, 'Sem1', 'A'),
(4, 3, 103, 'Sem1', 'B');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT name FROM Students WHERE department = 'CSE';

SELECT s.name, c.course_name, e.grade
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

UPDATE Students SET email = 'amit.sharma@college.com' WHERE student_id = 1;

DELETE FROM Enrollment WHERE enroll_id = 4;

CREATE VIEW student_course_view AS
SELECT s.name, c.course_name, e.semester, e.grade
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;
