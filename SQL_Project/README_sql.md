# Student Performance & Attendance Tracker

# 1. Project Introduction

This project is made using MySQL. It is used to store and manage student
details, faculty details, courses, attendance, and marks.

It helps an institute check student attendance, find student marks, and
create simple reports.

# 2. Database Name

`student_performance_tracker`

# 3. Tables Used

This project contains 7 tables.

# 1. Departments

Stores department names.

-   `department_id` -- Unique ID of each department (Primary Key).
-   `department_name` -- Name of the department.

# 2. Students

Stores student information.

-   `student_id` -- Unique ID of each student (Primary Key).
-   `name` -- Student name.
-   `dob` -- Date of birth.
-   `gender` -- Gender.
-   `email` -- Email address.
-   `phone_number` -- Contact number.
-   `address` -- Student address.
-   `admission_date` -- Admission date.
-   `department_id` -- Department ID (Foreign Key).

# 3. Faculty

Stores faculty information.

-   `faculty_id` -- Unique ID of each faculty member (Primary Key).
-   `name` -- Faculty name.
-   `email` -- Faculty email.
-   `phone_number` -- Contact number.
-   `department_id` -- Department ID (Foreign Key).
-   `experience_years` -- Years of teaching experience.

# 4. Courses

Stores course information.

-   `course_id` -- Unique ID of each course (Primary Key).
-   `course_name` -- Course name.
-   `faculty_id` -- Faculty ID (Foreign Key). It can be NULL if no
    faculty is assigned.

# 5. Enrollments

Stores which student has joined which course.

-   `enrollment_id` -- Unique enrollment ID (Primary Key).
-   `student_id` -- Student ID (Foreign Key).
-   `course_id` -- Course ID (Foreign Key).
-   `enrollment_date` -- Date of enrollment.

A student cannot enroll in the same course more than once.

# 6. Attendance

Stores daily attendance of students.

-   `attendance_id` -- Unique attendance ID (Primary Key).
-   `student_id` -- Student ID (Foreign Key).
-   `course_id` -- Course ID (Foreign Key).
-   `attendance_date` -- Attendance date.
-   `status` -- Present, Absent, or Late.

# 7. Grades

Stores student marks for each course.

-   `grade_id` -- Unique grade ID (Primary Key).
-   `student_id` -- Student ID (Foreign Key).
-   `course_id` -- Course ID (Foreign Key).
-   `marks_obtained` -- Marks obtained by the student (0 to 100).

# 4. Table Relationships

-   One department can have many students.
-   One department can have many faculty members.
-   One faculty member can teach many courses.
-   One student can enroll in many courses.
-   One course can have many students.
-   Attendance is stored for each student and course.
-   Marks are stored for each student and course.

The `Enrollments` table connects the `Students` and `Courses` tables.