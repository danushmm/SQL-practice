SELECT * FROM student ;


 
 CREATE TABLE adding (
    student_id INT NOT NULL,
    department VARCHAR(50),
    phone_number VARCHAR(15),
    semister VARCHAR(50)
);

INSERT INTO adding (student_id, department, phone_number, semister)
VALUES
(1, 'COMPUTERSCIENCE', '8008822331', '6TH SEM'),
(2, 'DATASCIENCE', '1234567891', '5TH SEM'),
(3, 'DATANALYTICS', '9876543210', '4TH SEM'),
(4, 'FULLSTACK', '2345678912', '3RD SEM'),
(6, 'AI', '3456789218', '4TH SEM'),
(7, 'COMPUTERSCIENCE', '4567891235', '6TH SEM'),
(8, 'DATANALYTICS', '7654321987', '4TH SEM'),
(9, 'FULLSTACK', '5678943210', '2ND SEM');

SELECT * FROM  adding ;
'--------------------------------------------------------------------------COMBAINING DATA -------------------------------------------------------------------------'

'--------------------------------JOINS----------------------------------------'
SELECT student.student_id ,
student_name, 
gender, 
adding.department, 
adding.semister
 FROM student 
INNER JOIN adding 
ON student.student_id = adding.student_id ;
'---------------------------------------------------------------------LEFT JOIN ---------------------------------------'

SELECT S.student_id ,
student_name, 
gender, 
A.department, 
A.semister
 FROM student AS S 
LEFT JOIN adding AS  A
ON S.student_id = A.student_id ;

'-----------------------------------------------------------RIGHT JOIN ------------------------------------------'


SELECT S.student_id ,
student_name, 
gender, 
A.department, 
A.semister
 FROM student AS S 
RIGHT JOIN adding AS  A
ON S.student_id = A.student_id ;

'----------------------------------------------------------- FULL JOIN ------------------------------------------'
SELECT 
    S.student_id,
    S.student_name,
    S.gender,
    A.department,
    A.semister
FROM student AS S
LEFT JOIN adding AS A
ON S.student_id = A.student_id

UNION

SELECT 
    S.student_id,
    S.student_name,
    S.gender,
    A.department,
    A.semister
FROM student AS S
RIGHT JOIN adding AS A
ON S.student_id = A.student_id;


' ----------------------------------------------------------------------------LEFT ANTI JOIN ------------------------------------------------'

SELECT * 
FROM student AS S 
LEFT JOIN adding AS A 
ON S.student_id = A.student_id
WHERE A.student_id IS NULL ;

'-------------------------------------------------------------------- CROSS JOIN ---------------------------------------'

SELECT *
FROM student 
CROSS JOIN adding ;

'----------------------------------------------------------------------MULTIPLE JOIN -------------------------------------------------------------'

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);
INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Data Science'),
(3, 'Data Analytics'),
(4, 'Commerce');

CREATE TABLE studentes (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    department_id INT
);

INSERT INTO studentes VALUES
(1, 'Monika', 22, 'Female', 'Mysore', 1),
(2, 'Rahul', 23, 'Male', 'Bangalore', 2),
(3, 'Priya', 21, 'Female', 'Mysore', 3),
(4, 'Arjun', 24, 'Male', 'Chennai', 1),
(5, 'Sneha', 22, 'Female', 'Mumbai', 2),
(6, 'Kiran', 23, 'Male', 'Delhi', 4),
(7, 'Anjali', 21, 'Female', 'Bangalore', 3),
(8, 'Vikram', 25, 'Male', 'Hyderabad', 1),
(9, 'Pooja', 22, 'Female', 'Chennai', 4),
(10, 'Rohan', 24, 'Male', 'Mysore', 2);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    fees INT
);
INSERT INTO courses VALUES
(101, 'Python', 5000),
(102, 'SQL', 4000),
(103, 'Power BI', 6000),
(104, 'Excel', 3000),
(105, 'Machine Learning', 8000);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    grade VARCHAR(5)
);
INSERT INTO enrollments VALUES
(1, 1, 101, 90, 'A'),
(2, 1, 102, 85, 'A'),
(3, 2, 101, 78, 'B'),
(4, 2, 103, 88, 'A'),
(5, 3, 102, 92, 'A'),
(6, 3, 104, 75, 'B'),
(7, 4, 105, 95, 'A'),
(8, 4, 101, 80, 'B'),
(9, 5, 103, 89, 'A'),
(10, 5, 105, 91, 'A'),
(11, 6, 104, 65, 'C'),
(12, 7, 102, 87, 'A'),
(13, 8, 105, 72, 'B'),
(14, 9, 101, 82, 'B'),
(15, 10, 103, 94, 'A');


SELECT * FROM studentes;

SELECT * FROM departments;

SELECT * FROM courses;

SELECT * FROM enrollments;


SELECT  *FROM students AS S
LEFT JOIN enrollments AS e
ON s.student_id = e.enrollment_id 
LEFT JOIN departments AS d 
ON s.student_id = d.department_id;

'-----------------------------------------------------------------------------------------SET OPERATION _----------------------------------------------------------------'
