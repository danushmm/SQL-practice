------------------------------------------BIGNNER-TO-MASTER SQL -------------------------------------------
------------------------------------------LEVEL 1 - BASIC -----------------------------------------
-------SELECT AND FROM ------------
SELECT *
FROM patient ;

SELECT *
FROM test_report ;

--------------------WHERE---------------------
----IT IS USED TO FILTER THE DATA ----

SELECT 
first_name , 
last_name 
FROM patient 
WHERE id = 101 ;

-------------------AND , OR , NOT ------------------------
----AND--------
--BOTH CONDISTION MUST BE TRUE----
SELECT 
first_name, 
last_name
FROM patient 
WHERE city = 'HASSAN' AND id = 101 ;

-------OR--------------
SELECT 
first_name, 
last_name
FROM patient 
WHERE city = 'HASSAN' OR id = 101 ;

-------------- NOT -----------
SELECT 
first_name, 
last_name
FROM patient 
WHERE city != 'HASSAN' ;

----------------------------------------ORDER BY ------------------------
SELECT *
FROM test_report 
ORDER BY case_id  DESC ;


SELECT *
FROM test_report 
ORDER BY doctor_name  ;
------------WHERE + ORDER BY ---------------
SELECT *
FROM test_report 
WHERE problem_case != 'PRIVAT'
ORDER BY case_id  DESC ;

-----------both ASC and DESC ------------
SELECT *
FROM test_report 
WHERE problem_case != 'PRIVAT'
ORDER BY case_id  DESC , doctor_name ASC ;

-------------------------DISTINCT and  LIMIT ---------------------
-------------DISTINCT-------------
----USED TO REMOVE DUPLICAT VALUES----
SELECT DISTINCT *
FROM patient ;

-----------------LIMIT----------------
SELECT *
FROM patient 
LIMIT 3 ;

--------------------------------------------------------------LIKE , IN , BETWEEN ---------------------------------------------------------------------
------LIKE------
SELECT *
FROM patient
WHERE first_name LIKE 'M%'
ORDER BY last_name  DESC ;

-----------------IN---------------
SELECT *
FROM patient
WHERE id IN (102 ,104) 
ORDER BY last_name  DESC ;
----------------BETWEEN----------
SELECT *
FROM patient
WHERE id BETWEEN 102 AND 104
ORDER BY last_name  DESC ;

SELECT *
FROM patient
WHERE id BETWEEN 102 AND 104 AND first_name LIKE 'M%'
ORDER BY last_name  DESC ;

------------NULL, IS NULL , IS NOT NULL ------------------
SELECT *
FROM patient
WHERE city IS not NULL
ORDER BY last_name  DESC ;

SELECT *
FROM patient
WHERE id IS  NULL
ORDER BY last_name  DESC ;
__________________________________________AGGREGATE_______________________________________________
CREATE TABLE STUDENTSSS (
    ID INT PRIMARY KEY,
    S_NAME VARCHAR(30),
    DOB DATE,
    GENDER VARCHAR(30),
    MARKS INT,
    DEPARTMEN_ID INT
);


INSERT INTO STUDENTSSS VALUES
(101, 'MONIKA', '2003-10-30', 'FEMALE', 90, 1011),
(102, 'MANYA', '2004-08-29', 'FEMALE', 90, 1012),
(103, 'MAMATHA', '2005-10-23', 'FEMALE', 88, 1013),
(104, 'DARSHAN', '1995-12-30', 'MALE', 100, 1014),
(105, 'SAGAR', '1997-09-25', 'MALE', 76, 1015);

SELECT SUM(MARKS) FROM STUDENTSSS ;
-----------------------AVREAGE---------------
SELECT AVG(MARKS) FROM STUDENTSSS ;
----------------------------MAX--------------
SELECT MAX(MARKS) FROM STUDENTSSS ;
--------------------------------MIN----------
SELECT 
MIN(MARKS) AS MINIMUN_NUMBER
FROM STUDENTSSS ;
---------------------COUNT-------------------
SELECT COUNT(S_NAME) AS COUNT_NUMBER
FROM STUDENTSSS ;
--------------------------------------------------------------------------GROUP BY ------------------------------------------------------------
ALTER TABLE STUDENTSSS 
ADD COURSE VARCHAR(30);

UPDATE STUDENTSSS SET COURSE = 'BCA' WHERE ID = 101;
UPDATE STUDENTSSS SET COURSE = 'BSC' WHERE ID = 102;
UPDATE STUDENTSSS SET COURSE = 'MCA' WHERE ID = 103;
UPDATE STUDENTSSS SET COURSE = 'BBA' WHERE ID = 104;
UPDATE STUDENTSSS SET COURSE = 'BCA' WHERE ID = 105;

SELECT * FROM STUDENTSSS ;

SELECT COURSE,
 AVG(MARKS) AS AVERAGE_MARKS 
 FROM STUDENTSSS 
 GROUP BY COURSE ;
 
SELECT COURSE,
 COUNT(*) AS TOTAL_STUDENTS 
 FROM STUDENTSSS 
 GROUP BY COURSE ;
 
 ---------------------GROUP BY + WHERE ----------------------------
  SELECT COURSE,
 AVG(MARKS) AS AVERAGE_MARKS 
 FROM STUDENTSSS 
 WHERE MARKS < 90
 GROUP BY COURSE ;
 
 ---------------------------HAVING -----------------------------
  WHERE : TO_FILTER_ROWS
  HAVING : TO_FILTER_GROUP
  
  SELECT COURSE,
 AVG(MARKS) AS AVERAGE_MARKS 
 FROM STUDENTSSS 
 GROUP BY COURSE 
 HAVING AVG(MARKS) >= 90 ;
 
 ------------------------------------------- QUERY STRUCTURE---------------------
	 SELELCT COLUMN ,
	 AGGREGATE_FUNCTION(COLUMN)
	 FROM TABLE 
	 WHERE CONDITION
	 GROUP BY 
	 HAVING 
	 ORDER BY 
     ----------------------------------------------CASE WHEN-----------------------------------
     SELECT S_NAME ,
     MARKS,
      CASE
        WHEN MARKS > 90 THEN 'A'
        WHEN MARKS  > 80 THEN 'B'
        ELSE 'C'
END AS final 
FROM STUDENTSSS ;

-------------------------------------------------update-------------------------------------------
ALTER TABLE STUDENTSSS
ADD EMAIL VARCHAR(50) ;
UPDATE STUDENTSSS 
SET EMAIL = 'MONIKA@GMAIL' WHERE ID = '101';
UPDATE STUDENTSSS 
SET EMAIL = 'MANYA@GMAIL'  WHERE ID = 102;
UPDATE STUDENTSSS
SET EMAIL = 'MAMATHA@GMAIL'  WHERE ID = 103;
UPDATE STUDENTSSS
SET EMAIL = 'DARSHAN@GMAIL'  WHERE ID = 104;
UPDATE STUDENTSSS
SET EMAIL = 'SAGAR@GMAIL'  WHERE ID = 105;
 
 SELECT * FROM STUDENTSSS ;
 
 --------------------------------------------------------DELETE -------------------------------------------
 DELETE FROM STUDENTSSS
 WHERE ID = '105' ;

SELECT S_NAME , 
ID  
FROM STUDENTSSS 
WHERE S_NAME LIKE 'MANYA' ;





 



