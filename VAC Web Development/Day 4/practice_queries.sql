-- =====================================================
-- Hands-on Practice: Joins, Subqueries and Views
-- Works in MySQL / MariaDB (small tweaks noted for others)
-- =====================================================

DROP DATABASE IF EXISTS college_db;
CREATE DATABASE college_db;
USE college_db;

-- -----------------------------------------------------
-- 1. CREATE TABLES
-- -----------------------------------------------------
CREATE TABLE Departments (
    Dept_ID    INT PRIMARY KEY,
    Dept_Name  VARCHAR(50) NOT NULL
);

CREATE TABLE Students (
    Student_ID    INT PRIMARY KEY,
    Student_Name  VARCHAR(50) NOT NULL,
    City          VARCHAR(50),
    Marks         INT,
    Dept_ID       INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

-- -----------------------------------------------------
-- 2. INSERT SAMPLE DATA
-- -----------------------------------------------------
INSERT INTO Departments (Dept_ID, Dept_Name) VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'MECH'),
(4, 'CIVIL');      -- no students here (useful for Subquery Q5)

INSERT INTO Students (Student_ID, Student_Name, City, Marks, Dept_ID) VALUES
(101, 'Arun',   'Chennai',    78, 1),
(102, 'Bala',   'Madurai',    65, 1),
(103, 'Charan', 'Sivakasi',   88, 2),
(104, 'Divya',  'Coimbatore', 92, 1),
(105, 'Esha',   'Trichy',     55, 3),
(106, 'Farhan', 'Salem',      70, 2);

-- Check the data
SELECT * FROM Departments;
SELECT * FROM Students;


-- =====================================================
-- SUBQUERIES: PRACTICE QUESTIONS
-- =====================================================

-- Q1. Display the student details of students who scored more than
--     the average marks of all students.   (Hint: AVG())
SELECT *
FROM Students
WHERE Marks > (SELECT AVG(Marks) FROM Students);


-- Q2. Display the student details of the student who scored the
--     highest marks.   (Hint: MAX())
SELECT *
FROM Students
WHERE Marks = (SELECT MAX(Marks) FROM Students);


-- Q3. Display the names of students who belong to the CSE department.
--     (Hint: IN / Subquery)
SELECT Student_Name
FROM Students
WHERE Dept_ID IN (SELECT Dept_ID
                  FROM Departments
                  WHERE Dept_Name = 'CSE');


-- Q4. Display the names of students who scored more than Bala.
--     (Hint: Subquery + compare)
SELECT Student_Name
FROM Students
WHERE Marks > (SELECT Marks
               FROM Students
               WHERE Student_Name = 'Bala');


-- Q5. Display the departments that have at least one student.
--     (Hint: IN / Subquery)
SELECT *
FROM Departments
WHERE Dept_ID IN (SELECT Dept_ID FROM Students);


-- =====================================================
-- VIEWS: PRACTICE QUESTIONS
-- =====================================================

-- Q6 (Views Q1). Create a view named Student_View to display
--     Student_ID, Student_Name and City.   (CREATE VIEW)
CREATE VIEW Student_View AS
SELECT Student_ID, Student_Name, City
FROM Students;


-- Q7 (Views Q2). Display all records from Student_View.   (SELECT)
SELECT * FROM Student_View;


-- Q8 (Views Q3). Create a view named Department_Student_View to display
--     Student_Name and Dept_Name using Students and Departments tables.
--     (JOIN with VIEW)
CREATE VIEW Department_Student_View AS
SELECT s.Student_Name, d.Dept_Name
FROM Students s
JOIN Departments d
  ON s.Dept_ID = d.Dept_ID;

-- See the result of the join view
SELECT * FROM Department_Student_View;
