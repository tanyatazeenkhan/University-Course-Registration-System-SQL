-- ============================================================
-- University Course Registration System
-- CC-230 Database Systems - Semester Project
-- Milestone 2: Implementation & Deliverables
-- Project by:Tanya Tazeen Khan 
-- ============================================================

-- ============================================================
-- 0. DATABASE CREATION
-- ============================================================
DROP DATABASE IF EXISTS university_course_registration;
CREATE DATABASE university_course_registration;
USE university_course_registration;

-- ============================================================
-- 1. DDL - TABLE CREATION
-- ============================================================

DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Instructor;
DROP TABLE IF EXISTS Department;

-- Table: Department
CREATE TABLE Department (
    dept_id     VARCHAR(10) PRIMARY KEY,
    dept_name   VARCHAR(100) NOT NULL,
    building    VARCHAR(50)
);

-- Table: Instructor
CREATE TABLE Instructor (
    instructor_id  VARCHAR(10) PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    `rank`          VARCHAR(50),               -- e.g. Lecturer / Professor
    dept_id         VARCHAR(10),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Table: Course
CREATE TABLE Course (
    course_id       VARCHAR(10) PRIMARY KEY,
    title           VARCHAR(150) NOT NULL,
    credits         INT NOT NULL CHECK (credits > 0),
    level           VARCHAR(30),               -- e.g. Undergraduate / Graduate
    dept_id         VARCHAR(10),
    instructor_id   VARCHAR(10),
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- Table: Student
CREATE TABLE Student (
    student_id  VARCHAR(10) PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    dob         DATE,
    phone       VARCHAR(20)
);

-- Table: Enrollment
CREATE TABLE Enrollment (
    enroll_id    VARCHAR(10) PRIMARY KEY,
    enroll_date  DATE NOT NULL,
    grade        VARCHAR(5),                  -- NULL until awarded
    student_id   VARCHAR(10),
    course_id    VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- ============================================================
-- 2. DML - SAMPLE DATA INSERTION (10+ records per table)
-- ============================================================

-- ---------------- Department (10 records) ----------------
INSERT INTO Department (dept_id, dept_name, building) VALUES
('D01', 'Computer Science', 'CS Block A'),
('D02', 'Artificial Intelligence', 'AI Block B'),
('D03', 'Electrical Engineering', 'EE Block C'),
('D04', 'Mathematics', 'Science Block'),
('D05', 'Physics', 'Science Block'),
('D06', 'Business Administration', 'Management Block'),
('D07', 'English', 'Humanities Block'),
('D08', 'Software Engineering', 'CS Block A'),
('D09', 'Data Science', 'AI Block B'),
('D10', 'Civil Engineering', 'Engineering Block');

-- ---------------- Instructor (10 records) ----------------
INSERT INTO Instructor (instructor_id, name, email, `rank`, dept_id) VALUES
('I01', 'Dr. Ahsan Raza', 'ahsan.raza@umt.edu.pk', 'Professor', 'D01'),
('I02', 'Dr. Sara Aziz', 'sara.aziz@umt.edu.pk', 'Associate Professor', 'D02'),
('I03', 'Mr. Bilal Hassan', 'bilal.hassan@umt.edu.pk', 'Lecturer', 'D03'),
('I04', 'Dr. Fatima Noor', 'fatima.noor@umt.edu.pk', 'Professor', 'D04'),
('I05', 'Dr. Imran Sheikh', 'imran.sheikh@umt.edu.pk', 'Assistant Professor', 'D05'),
('I06', 'Ms. Areeba Khalid', 'areeba.khalid@umt.edu.pk', 'Lecturer', 'D06'),
('I07', 'Dr. Kamran Yousaf', 'kamran.yousaf@umt.edu.pk', 'Associate Professor', 'D07'),
('I08', 'Dr. Hina Saeed', 'hina.saeed@umt.edu.pk', 'Professor', 'D08'),
('I09', 'Mr. Talha Mansoor', 'talha.mansoor@umt.edu.pk', 'Lecturer', 'D09'),
('I10', 'Dr. Nadia Iqbal', 'nadia.iqbal@umt.edu.pk', 'Assistant Professor', 'D10');

-- ---------------- Course (12 records) ----------------
INSERT INTO Course (course_id, title, credits, level, dept_id, instructor_id) VALUES
('C01', 'Database Systems', 3, 'Undergraduate', 'D01', 'I01'),
('C02', 'Artificial Intelligence Fundamentals', 3, 'Undergraduate', 'D02', 'I02'),
('C03', 'Digital Logic Design', 4, 'Undergraduate', 'D03', 'I03'),
('C04', 'Linear Algebra', 3, 'Undergraduate', 'D04', 'I04'),
('C05', 'Classical Mechanics', 3, 'Undergraduate', 'D05', 'I05'),
('C06', 'Principles of Management', 3, 'Undergraduate', 'D06', 'I06'),
('C07', 'Technical Writing', 2, 'Undergraduate', 'D07', 'I07'),
('C08', 'Software Requirements Engineering', 3, 'Undergraduate', 'D08', 'I08'),
('C09', 'Machine Learning', 3, 'Graduate', 'D09', 'I09'),
('C10', 'Structural Analysis', 4, 'Undergraduate', 'D10', 'I10'),
('C11', 'Operating Systems', 3, 'Undergraduate', 'D01', 'I01'),
('C12', 'Deep Learning', 3, 'Graduate', 'D02', 'I02');

-- ---------------- Student (12 records) ----------------
INSERT INTO Student (student_id, name, email, dob, phone) VALUES
('S01', 'Hassan Ali', 'hassan.ali@students.umt.edu.pk', '2003-04-12', '03001234567'),
('S02', 'Ayesha Tariq', 'ayesha.tariq@students.umt.edu.pk', '2003-07-22', '03011234567'),
('S03', 'Usman Farooq', 'usman.farooq@students.umt.edu.pk', '2002-11-05', '03021234567'),
('S04', 'Mahnoor Sheikh', 'mahnoor.sheikh@students.umt.edu.pk', '2003-01-15', '03031234567'),
('S05', 'Zeeshan Ahmed', 'zeeshan.ahmed@students.umt.edu.pk', '2002-09-30', '03041234567'),
('S06', 'Hira Younas', 'hira.younas@students.umt.edu.pk', '2003-03-18', '03051234567'),
('S07', 'Omar Sultan', 'omar.sultan@students.umt.edu.pk', '2002-12-25', '03061234567'),
('S08', 'Sana Malik', 'sana.malik@students.umt.edu.pk', '2003-06-09', '03071234567'),
('S09', 'Bilal Khan', 'bilal.khan@students.umt.edu.pk', '2002-08-14', '03081234567'),
('S10', 'Rabia Saeed', 'rabia.saeed@students.umt.edu.pk', '2003-02-27', '03091234567'),
('S11', 'Talha Mansoor', 'talha.mansoor2@students.umt.edu.pk', '2002-10-19', '03101234567'),
('S12', 'Areeba Noor', 'areeba.noor@students.umt.edu.pk', '2003-05-03', '03111234567');

-- ---------------- Enrollment (15 records) ----------------
INSERT INTO Enrollment (enroll_id, enroll_date, grade, student_id, course_id) VALUES
('E01', '2026-01-10', 'A',  'S01', 'C01'),
('E02', '2026-01-10', 'B+', 'S01', 'C11'),
('E03', '2026-01-11', 'A-', 'S02', 'C02'),
('E04', '2026-01-11', 'B',  'S02', 'C04'),
('E05', '2026-01-12', 'A',  'S03', 'C03'),
('E06', '2026-01-12', NULL, 'S03', 'C10'),
('E07', '2026-01-13', 'B+', 'S04', 'C02'),
('E08', '2026-01-13', 'A',  'S04', 'C12'),
('E09', '2026-01-14', 'C+', 'S05', 'C05'),
('E10', '2026-01-14', 'B',  'S06', 'C06'),
('E11', '2026-01-15', NULL, 'S07', 'C07'),
('E12', '2026-01-15', 'A-', 'S08', 'C08'),
('E13', '2026-01-16', 'B+', 'S09', 'C01'),
('E14', '2026-01-16', 'A',  'S10', 'C09'),
('E15', '2026-01-17', 'B',  'S11', 'C09');

-- ============================================================
-- 3. QUERY SUITE (10 Queries)
-- ============================================================

-- --------------------------------------------------------------
-- Q1. Filtering: List all undergraduate courses with 3 credits.
-- Business problem: Help advisors quickly find standard 3-credit
-- undergraduate courses for semester planning.
-- --------------------------------------------------------------
SELECT course_id, title, credits, level
FROM Course
WHERE level = 'Undergraduate' AND credits = 3;

-- --------------------------------------------------------------
-- Q2. Filtering: Find all enrollments where the grade has not yet
-- been awarded (NULL grade).
-- Business problem: Identify pending grade entries for instructors.
-- --------------------------------------------------------------
SELECT enroll_id, student_id, course_id, enroll_date
FROM Enrollment
WHERE grade IS NULL;

-- --------------------------------------------------------------
-- Q3. JOIN: Show each student's name along with the course title
-- and grade they received.
-- Business problem: Generate a basic transcript view per student.
-- --------------------------------------------------------------
SELECT s.name AS student_name, c.title AS course_title, e.grade
FROM Enrollment e
INNER JOIN Student s ON e.student_id = s.student_id
INNER JOIN Course c ON e.course_id = c.course_id
ORDER BY s.name;

-- --------------------------------------------------------------
-- Q4. JOIN (multi-table): List each course with its title,
-- the department offering it, and the instructor teaching it.
-- Business problem: Produce a course catalogue with department
-- and instructor info for student advising.
-- --------------------------------------------------------------
SELECT c.course_id, c.title, d.dept_name, i.name AS instructor_name
FROM Course c
INNER JOIN Department d ON c.dept_id = d.dept_id
INNER JOIN Instructor i ON c.instructor_id = i.instructor_id;

-- --------------------------------------------------------------
-- Q5. JOIN: List all instructors along with the department they
-- belong to, including instructors not yet assigned a course.
-- Business problem: HR/admin view of all faculty and their
-- home department.
-- --------------------------------------------------------------
SELECT i.name AS instructor_name, i.rank, d.dept_name
FROM Instructor i
LEFT JOIN Department d ON i.dept_id = d.dept_id;

-- --------------------------------------------------------------
-- Q6. Aggregation (COUNT + GROUP BY): Count the number of students
-- enrolled in each course.
-- Business problem: Help department heads identify popular and
-- under-enrolled courses.
-- --------------------------------------------------------------
SELECT c.course_id, c.title, COUNT(e.enroll_id) AS total_enrollments
FROM Course c
LEFT JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
ORDER BY total_enrollments DESC;

-- --------------------------------------------------------------
-- Q7. Aggregation (AVG + GROUP BY): Find the average number of
-- credits offered per department.
-- Business problem: Curriculum planning - compare course load
-- across departments.
-- --------------------------------------------------------------
SELECT d.dept_name, AVG(c.credits) AS avg_credits
FROM Department d
INNER JOIN Course c ON d.dept_id = c.dept_id
GROUP BY d.dept_id, d.dept_name;

-- --------------------------------------------------------------
-- Q8. Aggregation (SUM, MAX, MIN): Show total, highest, and lowest
-- credit hours across all courses.
-- Business problem: Academic office needs overall credit-hour
-- statistics for accreditation reporting.
-- --------------------------------------------------------------
SELECT SUM(credits) AS total_credits,
       MAX(credits) AS max_credits,
       MIN(credits) AS min_credits
FROM Course;

-- --------------------------------------------------------------
-- Q9. GROUP BY + HAVING: List instructors who teach more than
-- one course.
-- Business problem: Identify faculty with heavy teaching loads
-- for workload balancing.
-- --------------------------------------------------------------
SELECT i.instructor_id, i.name, COUNT(c.course_id) AS courses_taught
FROM Instructor i
INNER JOIN Course c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.name
HAVING COUNT(c.course_id) > 1;

-- --------------------------------------------------------------
-- Q10. Subquery: Find all students who are enrolled in
-- 'Database Systems' (course title given, course_id resolved
-- via subquery).
-- Business problem: Get a roster of students for a specific
-- course without hardcoding its course_id.
-- --------------------------------------------------------------
SELECT s.student_id, s.name, s.email
FROM Student s
WHERE s.student_id IN (
    SELECT e.student_id
    FROM Enrollment e
    WHERE e.course_id = (
        SELECT course_id FROM Course WHERE title = 'Database Systems'
    )
);
