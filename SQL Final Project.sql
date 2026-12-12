CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Students
(
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses
(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors
(
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments
(
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Aarav', 'Patel', 'aarav.patel@email.com', '2001-03-12', '2023-07-15'),
(4, 'Diya', 'Shah', 'diya.shah@email.com', '2002-06-20', '2023-08-01'),
(5, 'Rohan', 'Mehta', 'rohan.mehta@email.com', '2000-11-02', '2022-09-10'),
(6, 'Isha', 'Desai', 'isha.desai@email.com', '2001-12-18', '2024-01-10'),
(7, 'Karan', 'Joshi', 'karan.joshi@email.com', '1999-09-08', '2021-07-20'),
(8, 'Mira', 'Trivedi', 'mira.trivedi@email.com', '2002-02-14', '2024-06-01'),
(9, 'Dev', 'Parikh', 'dev.parikh@email.com', '2000-04-22', '2022-08-15'),
(10, 'Sara', 'Kapoor', 'sara.kapoor@email.com', '2001-07-30', '2023-01-05'),
(11, 'Neil', 'Verma', 'neil.verma@email.com', '2002-10-11', '2024-07-01'),
(12, 'Anaya', 'Rao', 'anaya.rao@email.com', '2000-08-19', '2022-07-25');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Database Management Systems', 1, 4),
(104, 'Web Development', 1, 3),
(105, 'Operating Systems', 1, 4),
(106, 'Computer Networks', 1, 3),
(201, 'Calculus', 2, 4),
(202, 'Linear Algebra', 2, 3),
(203, 'Discrete Mathematics', 2, 3),
(204, 'Probability and Statistics', 2, 4),
(205, 'Numerical Methods', 2, 3);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 68000);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 1, 102, '2022-08-02'),
(3, 2, 102, '2021-08-01'),
(4, 3, 101, '2023-07-15'),
(5, 4, 101, '2023-08-01'),
(6, 5, 101, '2022-09-10'),
(7, 6, 101, '2024-01-10'),
(8, 7, 101, '2021-07-20'),
(9, 8, 101, '2024-06-01'),
(10, 9, 101, '2022-08-15'),
(11, 10, 101, '2023-01-05'),
(12, 11, 101, '2024-07-01'),
(13, 12, 101, '2022-07-25'),
(14, 2, 201, '2021-08-03'),
(15, 3, 201, '2023-07-16'),
(16, 4, 202, '2023-08-02'),
(17, 5, 203, '2022-09-12'),
(18, 6, 204, '2024-01-12'),
(19, 7, 205, '2021-07-22'),
(20, 8, 102, '2024-06-03'),
(21, 9, 103, '2022-08-17'),
(22, 10, 104, '2023-01-07'),
(23, 11, 105, '2024-07-03'),
(24, 12, 106, '2022-07-27');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

INSERT INTO Departments VALUES (99, 'Temporary Department');
SELECT * FROM Departments WHERE DepartmentID = 99;
UPDATE Departments SET DepartmentName = 'Updated Department' WHERE DepartmentID = 99;
SELECT * FROM Departments WHERE DepartmentID = 99;
DELETE FROM Departments WHERE DepartmentID = 99;

INSERT INTO Students VALUES
(99, 'Test', 'Student', 'test.student@email.com', '2000-01-01', '2025-01-01');
SELECT * FROM Students WHERE StudentID = 99;
UPDATE Students SET FirstName = 'Updated' WHERE StudentID = 99;
SELECT * FROM Students WHERE StudentID = 99;
DELETE FROM Students WHERE StudentID = 99;

INSERT INTO Courses VALUES (999, 'Temporary Course', 1, 3);
SELECT * FROM Courses WHERE CourseID = 999;
UPDATE Courses SET CourseName = 'Updated Course' WHERE CourseID = 999;
SELECT * FROM Courses WHERE CourseID = 999;
DELETE FROM Courses WHERE CourseID = 999;

INSERT INTO Instructors VALUES
(99, 'Test', 'Instructor', 'test.instructor@univ.com', 1, 50000);
SELECT * FROM Instructors WHERE InstructorID = 99;
UPDATE Instructors SET Salary = 55000 WHERE InstructorID = 99;
SELECT * FROM Instructors WHERE InstructorID = 99;
DELETE FROM Instructors WHERE InstructorID = 99;

INSERT INTO Enrollments VALUES (999, 1, 201, '2025-01-01');
SELECT * FROM Enrollments WHERE EnrollmentID = 999;
UPDATE Enrollments SET EnrollmentDate = '2025-02-01' WHERE EnrollmentID = 999;
SELECT * FROM Enrollments WHERE EnrollmentID = 999;
DELETE FROM Enrollments WHERE EnrollmentID = 999;

SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

SELECT TOP 5 Courses.CourseID, Courses.CourseName, Courses.DepartmentID, Courses.Credits
FROM Courses
INNER JOIN Departments ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics';

SELECT Courses.CourseID, Courses.CourseName, COUNT(Enrollments.StudentID) AS TotalStudents
FROM Courses
LEFT JOIN Enrollments ON Courses.CourseID = Enrollments.CourseID
GROUP BY Courses.CourseID, Courses.CourseName
HAVING COUNT(Enrollments.StudentID) > 5;

SELECT Students.StudentID, Students.FirstName, Students.LastName
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY Students.StudentID, Students.FirstName, Students.LastName
HAVING COUNT(DISTINCT Courses.CourseName) = 2;

SELECT DISTINCT Students.StudentID, Students.FirstName, Students.LastName
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseName = 'Introduction to SQL'
   OR Courses.CourseName = 'Data Structures';

SELECT AVG(CAST(Credits AS DECIMAL(10,2))) AS AverageCredits
FROM Courses;

SELECT MAX(Instructors.Salary) AS MaximumSalary
FROM Instructors
INNER JOIN Departments ON Instructors.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Computer Science';

SELECT Departments.DepartmentID, Departments.DepartmentName,
       COUNT(DISTINCT Enrollments.StudentID) AS TotalStudents
FROM Departments
LEFT JOIN Courses ON Departments.DepartmentID = Courses.DepartmentID
LEFT JOIN Enrollments ON Courses.CourseID = Enrollments.CourseID
GROUP BY Departments.DepartmentID, Departments.DepartmentName;

SELECT Students.StudentID, Students.FirstName, Students.LastName,
       Courses.CourseID, Courses.CourseName
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

SELECT Students.StudentID, Students.FirstName, Students.LastName,
       Courses.CourseID, Courses.CourseName
FROM Students
LEFT JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
LEFT JOIN Courses ON Enrollments.CourseID = Courses.CourseID;

SELECT Students.StudentID, Students.FirstName, Students.LastName,
       Courses.CourseID, Courses.CourseName
FROM Students
INNER JOIN Enrollments ON Students.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseID IN
(
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(*) > 10
);

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       COUNT(*) OVER (ORDER BY EnrollmentDate, StudentID) AS RunningTotal
FROM Students;

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATEADD(YEAR, -4, GETDATE()) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentCategory
FROM Students;
