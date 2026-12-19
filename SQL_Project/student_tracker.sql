CREATE DATABASE IF NOT EXISTS student_performance_tracker;

USE student_performance_tracker;

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    gender VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20),
    department_id INT,
    experience_years INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id)
);

CREATE TABLE Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id, attendance_date)
);

CREATE TABLE Grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id)
);

INSERT INTO Departments (department_name) VALUES
('Computer Science'),
('Information Technology'),
('Mechanical Engineering');

INSERT INTO Faculty (name, email, phone_number, department_id, experience_years) VALUES
('Amit Shah', 'amit.shah@example.com', '9876500001', 1, 8),
('Neha Patel', 'neha.patel@example.com', '9876500002', 1, 5),
('Rahul Mehta', 'rahul.mehta@example.com', '9876500003', 2, 3),
('Priya Desai', 'priya.desai@example.com', '9876500004', 3, 10),
('Karan Vyas', 'karan.vyas@example.com', '9876500005', 2, 2);

INSERT INTO Courses (course_name, faculty_id) VALUES
('Database Management System', 1),
('Python Programming', 2),
('Web Development', 3),
('Computer Networks', NULL),
('Engineering Mechanics', 4);

INSERT INTO Students
(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Aarav Shah', '2004-02-14', 'Male', 'aarav.shah@example.com', '9000000001', 'Ahmedabad', '2024-06-10', 1),
('Diya Patel', '2003-07-21', 'Female', 'diya.patel@example.com', '9000000002', 'Gandhinagar', '2023-06-12', 1),
('Rohan Mehta', '2004-11-05', 'Male', 'rohan.mehta@example.com', '9000000003', 'Ahmedabad', '2024-06-10', 2),
('Ananya Desai', '2003-04-18', 'Female', 'ananya.desai@example.com', '9000000004', 'Vadodara', '2023-06-12', 1),
('Vivaan Joshi', '2004-09-09', 'Male', 'vivaan.joshi@example.com', '9000000005', 'Surat', '2024-06-10', 2),
('Isha Trivedi', '2003-01-30', 'Female', 'isha.trivedi@example.com', '9000000006', 'Ahmedabad', '2023-06-12', 3),
('Kabir Parmar', '2004-05-25', 'Male', 'kabir.parmar@example.com', '9000000007', 'Rajkot', '2024-06-10', 1),
('Mira Shah', '2003-12-11', 'Female', 'mira.shah@example.com', '9000000008', 'Ahmedabad', '2023-06-12', 2),
('Dev Patel', '2004-08-02', 'Male', 'dev.patel@example.com', '9000000009', 'Nadiad', '2024-06-10', 1),
('Sara Khan', '2003-03-16', 'Female', 'sara.khan@example.com', '9000000010', 'Ahmedabad', '2023-06-12', 3);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-06-15'),
(1, 2, '2024-06-16'),
(2, 1, '2023-06-15'),
(2, 2, '2023-06-16'),
(3, 1, '2024-06-15'),
(3, 3, '2024-06-16'),
(4, 1, '2023-06-15'),
(4, 2, '2023-06-16'),
(5, 2, '2024-06-15'),
(5, 3, '2024-06-16'),
(6, 5, '2023-06-15'),
(6, 1, '2023-06-16'),
(7, 1, '2024-06-15'),
(7, 3, '2024-06-16'),
(8, 2, '2023-06-15'),
(8, 3, '2023-06-16'),
(9, 1, '2024-06-15'),
(9, 2, '2024-06-16');

INSERT INTO Grades (student_id, course_id, marks_obtained) VALUES
(1, 1, 95), (1, 2, 88),
(2, 1, 82), (2, 2, 91),
(3, 1, 45), (3, 3, 52),
(4, 1, 76), (4, 2, 84),
(5, 2, 68), (5, 3, 73),
(6, 5, 92), (6, 1, 89),
(7, 1, 35), (7, 3, 48),
(8, 2, 55), (8, 3, 42),
(9, 1, 97), (9, 2, 94);

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
(1, 1, '2026-12-01', 'Present'),
(1, 1, '2026-12-02', 'Present'),
(1, 1, '2026-12-03', 'Present'),
(1, 1, '2026-12-04', 'Late'),
(1, 1, '2026-12-05', 'Present'),
(2, 1, '2026-12-01', 'Present'),
(2, 1, '2026-12-02', 'Present'),
(2, 1, '2026-12-03', 'Absent'),
(2, 1, '2026-12-04', 'Present'),
(2, 1, '2026-12-05', 'Present'),
(3, 1, '2026-12-01', 'Present'),
(3, 1, '2026-12-02', 'Absent'),
(3, 1, '2026-12-03', 'Absent'),
(3, 1, '2026-12-04', 'Present'),
(4, 1, '2026-12-01', 'Present'),
(4, 1, '2026-12-02', 'Present'),
(4, 1, '2026-12-03', 'Present'),
(4, 1, '2026-12-04', 'Present'),
(5, 2, '2026-12-01', 'Present'),
(5, 2, '2026-12-02', 'Absent'),
(5, 2, '2026-12-03', 'Present'),
(5, 2, '2026-12-04', 'Late'),
(6, 5, '2026-12-01', 'Present'),
(6, 5, '2026-12-02', 'Present'),
(6, 5, '2026-12-03', 'Present'),
(6, 5, '2026-12-04', 'Present'),
(7, 1, '2026-12-01', 'Absent'),
(7, 1, '2026-12-02', 'Absent'),
(7, 1, '2026-12-03', 'Absent'),
(7, 1, '2026-12-04', 'Absent'),
(7, 1, '2026-12-05', 'Absent'),
(7, 1, '2026-12-06', 'Absent'),
(7, 1, '2026-12-07', 'Absent'),
(7, 1, '2026-12-08', 'Absent'),
(7, 1, '2026-12-09', 'Absent'),
(7, 1, '2026-12-10', 'Absent'),
(7, 1, '2026-12-11', 'Absent'),
(7, 1, '2026-12-12', 'Absent'),
(7, 1, '2026-12-13', 'Present'),
(8, 2, '2026-12-01', 'Absent'),
(8, 2, '2026-12-02', 'Absent'),
(8, 2, '2026-12-03', 'Absent'),
(8, 2, '2026-12-04', 'Present'),
(9, 1, '2026-12-01', 'Present'),
(9, 1, '2026-12-02', 'Present'),
(9, 1, '2026-12-03', 'Present'),
(9, 1, '2026-12-04', 'Present');

SELECT * FROM Students;
SELECT * FROM Faculty;
SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT * FROM Enrollments;
SELECT * FROM Attendance;
SELECT * FROM Grades;

INSERT INTO Students
(name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
('Test Student', '2005-01-01', 'Male', 'test.student@example.com', '9000000099', 'Ahmedabad', CURDATE(), 1);

UPDATE Students
SET phone_number = '9111111111'
WHERE student_id = 1;

DELETE FROM Students
WHERE email = 'test.student@example.com';

SELECT *
FROM Students
WHERE department_id = 1;

SELECT *
FROM Students
WHERE department_id = 1
LIMIT 10;

SELECT *
FROM Students
WHERE department_id = 1
AND gender = 'Female';

SELECT *
FROM Students
WHERE department_id = 1
OR department_id = 2;

SELECT *
FROM Students
WHERE NOT gender = 'Male';

SELECT s.student_id, s.name
FROM Students s
WHERE s.department_id = (
    SELECT department_id
    FROM Departments
    WHERE department_name = 'Computer Science'
);

SELECT
    s.student_id,
    s.name,
    SUM(g.marks_obtained) AS total_marks
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY total_marks DESC
LIMIT 10;

SELECT
    s.student_id,
    s.name,
    ROUND(
        100 * SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END)
        / COUNT(a.attendance_id), 2
    ) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;

SELECT
    s.student_id,
    s.name,
    a.attendance_percentage,
    g.average_marks
FROM Students s
JOIN (
    SELECT
        student_id,
        100 * SUM(status IN ('Present', 'Late')) / COUNT(*) AS attendance_percentage
    FROM Attendance
    GROUP BY student_id
) a ON s.student_id = a.student_id
JOIN (
    SELECT
        student_id,
        AVG(marks_obtained) AS average_marks
    FROM Grades
    GROUP BY student_id
) g ON s.student_id = g.student_id
WHERE a.attendance_percentage < 50
AND g.average_marks < 50;

SELECT
    s.student_id,
    s.name
FROM Students s
WHERE s.student_id IN (
    SELECT student_id
    FROM Grades
    WHERE marks_obtained > 90
)
OR s.student_id IN (
    SELECT student_id
    FROM Attendance
    GROUP BY student_id
    HAVING SUM(status IN ('Present', 'Late')) = COUNT(*)
);

SELECT f.faculty_id, f.name
FROM Faculty f
WHERE NOT EXISTS (
    SELECT *
    FROM Courses c
    WHERE c.faculty_id = f.faculty_id
);

SELECT *
FROM Students
ORDER BY name ASC;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    c.course_name,
    AVG(g.marks_obtained) AS average_marks
FROM Courses c
JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    AVG(attendance_percentage) AS average_attendance_percentage
FROM (
    SELECT
        student_id,
        100 * SUM(status IN ('Present', 'Late')) / COUNT(*) AS attendance_percentage
    FROM Attendance
    GROUP BY student_id
) AS student_attendance;

SELECT
    c.course_name,
    MAX(g.marks_obtained) AS highest_marks,
    MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

SELECT
    s.student_id,
    s.name,
    d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

SELECT
    s.student_id,
    s.name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

SELECT
    c.course_id,
    c.course_name,
    f.name AS faculty_name
FROM Faculty f
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id;

SELECT
    s.student_id,
    s.name,
    g.course_id,
    g.marks_obtained
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
UNION
SELECT
    s.student_id,
    s.name,
    g.course_id,
    g.marks_obtained
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id;

SELECT
    s.student_id,
    s.name,
    g.course_id,
    g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM Grades
);

SELECT
    c.course_name,
    f.name AS faculty_name,
    f.experience_years
FROM Courses c
JOIN Faculty f ON c.faculty_id = f.faculty_id
WHERE f.experience_years >= 5;

SELECT
    s.student_id,
    s.name,
    COUNT(a.attendance_id) AS missed_classes
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
HAVING COUNT(a.attendance_id) > 10;

SELECT
    MONTH(attendance_date) AS month_number,
    MONTHNAME(attendance_date) AS month_name,
    COUNT(*) AS total_records
FROM Attendance
GROUP BY MONTH(attendance_date)
ORDER BY month_number;

SELECT
    student_id,
    name,
    admission_date,
    TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

SELECT
    attendance_id,
    student_id,
    course_id,
    DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date,
    status
FROM Attendance;

SELECT
    faculty_id,
    UPPER(name) AS faculty_name
FROM Faculty;

SELECT
    student_id,
    TRIM(name) AS student_name
FROM Students;

SELECT
    student_id,
    COALESCE(email, 'Email Not Provided') AS email
FROM Students;

SELECT
    s.student_id,
    s.name,
    SUM(g.marks_obtained) AS overall_marks,
    RANK() OVER (ORDER BY SUM(g.marks_obtained) DESC) AS student_rank
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY student_rank;

SELECT
    student_id,
    course_id,
    attendance_date,
    status,
    ROUND(
        100 * SUM(status IN ('Present', 'Late')) OVER (
            PARTITION BY student_id, course_id
            ORDER BY attendance_date
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        )
    
    ) AS cumulative_attendance_percentage
FROM Attendance
ORDER BY student_id, course_id, attendance_date;

SELECT
    enrollment_month,
    monthly_students,
    SUM(monthly_students) OVER (ORDER BY enrollment_month) AS running_total
FROM (
    SELECT
        DATE_FORMAT(enrollment_date, '%Y-%m') AS enrollment_month,
        COUNT(*) AS monthly_students
    FROM Enrollments
    GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m')
) AS monthly_data
ORDER BY enrollment_month;

SELECT
    grade_id,
    student_id,
    course_id,
    marks_obtained,
    CASE
        WHEN marks_obtained > 90 THEN 'Excellent'
        WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM Grades;

SELECT
    s.student_id,
    s.name,
    ROUND(
        100 * SUM(a.status IN ('Present', 'Late')) / COUNT(a.attendance_id), 2
    ) AS attendance_percentage,
    CASE
        WHEN 100 * SUM(a.status IN ('Present', 'Late')) / COUNT(a.attendance_id) > 80
            THEN 'Regular'
        WHEN 100 * SUM(a.status IN ('Present', 'Late')) / COUNT(a.attendance_id) BETWEEN 50 AND 80
            THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;