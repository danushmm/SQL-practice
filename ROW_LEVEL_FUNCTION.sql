'____________________________________________________________________________________________ROW LEVEL FUNCTION______________________________________________________________'
'SINGLE LEVEL FUNCTION
MULTI LEVEL FUNCTION'
'_______________________________________________SINGLE ROW FUNCTION_____________________________________'
STRING FUNCTION
NUMBER FUNCTION
DATA AND TIME FUNCTION
NULL FUNCTION

'_________________________STRING FUNCTION___________________________'
'____________MANIPULATION____________________'
CONCAT
UPPER
LOWER
TRIM
REPLACE.
'___________CALCULATE_____________________'
LEN
'___________STRING EXLTRACTION________________'
LEFT
RIGHT
SUBSTRING
 
 
 '__________CONCAT____________'
 SELECT * FROM patient ;
 
SELECT 
first_name,
last_name,
CONCAT(first_name,'-',last_name) AS FULL_NAME
 FROM patient ;
 '_____________________upper and lower _______________________'
SELECT 
first_name,
last_name,
CONCAT(first_name,'-',last_name) AS FULL_NAME,
LOWER(first_name) AS small_letter,
UPPER(last_name) AS big_letter 
 FROM patient ;
 '___________________________________TRIM__________________'
 
 SELECT 
first_name,
LENGTH(first_name),
LENGTH(TRIM(first_name)) LEN_NAME,
LENGTH(first_name) - LENGTH(TRIM(first_name))
 FROM patient ;
 
 '____________________________________________REPLACE________________________'
 SELECT
 '8073433639' AS PHONENUMBERK,
 REPLACE('8073433639','3', '-')
 
 '____________________________________LEN__________________'
 SELECT 
 city,
 LENGTH(city) 
 FROM patient ;
 
 '____________________________left AND rigth__________________'
 SELECT 
 city,
 LEFT(city, 2),
 RIGHT(city,3)
 FROM patient ;
 
 '________________________SUBSTRING_____________'
 SELECT 
 city,
 LEFT(city, 2),
 RIGHT(city,3),
 SUBSTRING(city, 3, LENGTH(city))
 FROM patient ;
 
'____________________________________________NUMBER FUNCTION _____________________________'
ROUND 2
ROUND 1
ROUND 0
	 SELECT 3.516 ,
	 ROUND(3.516,2),
	 ROUND(3.516,1),
	ROUND(3.516,0);

'----------------------------------------ABS----------------------------'
SELECT -10 ,
ABS(-10),
ABS(10);
 
 '_____________________________________________________________________________________DATE AND TIME_______________________________________________________________________________________________________________'
 '____________________________________________PART EXTRACTION __________________________'
 DAY
 MONTH
 YEAR
 DATEPART
 DATENAME
 DATETRUNC
 EOMONTH
 '_____________________________________FORMAT AND CASTING ______________________________________'
 FORMAT
 CONVERT
 CAST 
 '___________________________________________CALCULATE____________________________________________'
 DATEADD
 DATEDIEF
 '_______________________________________________VALIDATION________________________________'
 ISDATE
 
 '__________________________________________DAY, MONTH, YEAR__________________________'
 SELECT 
 consult_date,
 DAy(consult_date) date,
 MONTH(consult_date) month,
 YEAR(consult_date) year 
 FROM test_report ;
 '________________DATEPART______________'
 SELECT 
 consult_date,
 DAy(consult_date) date,
 MONTH(consult_date) month,
 YEAR(consult_date) year ,
 WEEK(consult_date),
 HOUR(consult_date)
 FROM test_report ;
 '___________________________DATE NAME__________'
 
 SELECT 
 consult_date,
 DAy(consult_date) date,
 MONTH(consult_date) month,
 YEAR(consult_date) year ,
 WEEK(consult_date),
 HOUR(consult_date),
 DAYNAME(consult_date) DAY_NAME,
 MONTHNAME(consult_date)
 DATETRUNC
 FROM test_report ;
 '__________________________________________dateformate____________________'
 
SELECT 
consult_date,
DATE_FORMAT(consult_date,'%a')  short_weekday_name,
DATE_FORMAT(consult_date,'%W')  FULL_weekday_name,
DATE_FORMAT(consult_date,'%b')  short_month_name,
DATE_FORMAT(consult_date,'%M')  FULL_month_name,
DATE_FORMAT(consult_date,'%h')  hours,
DATE_FORMAT(consult_date,'%i')  minut,
DATE_FORMAT(consult_date,'%s')  seconds,
DATE_FORMAT(consult_date,'%y')  2digit_years
FROM test_report ;
SELECT
consult_date,
CONCAT('DATA', DATE_FORMAT(consult_date,'%Y')) digit_years
FROM test_report ;

 