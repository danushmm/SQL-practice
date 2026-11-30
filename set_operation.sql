CREATE TABLE patient (
id INT, 
first_name VARCHAR(50),
 last_name VARCHAR(50),
 city VARCHAR(50),
 id_code VARCHAR(50) 
 );
 INSERT INTO patient VALUES
 (101 , 'MONIKA' , 'KAKANMANE' , 'HASSAN' , '#101' ),
 (102 , 'MANYA' , 'P' , 'BELUR' , '#102');
 INSERT INTO patient VALUES
 (103 , 'AISHWARYA' , 'SBRR' ,'MYSURE', '#103' ), 
 (104 , 'KUSHI' , 'SDM' , 'SDM' , '#104'),
 (105, 'SHETTY', 'ONLINE' , 'BENGALURU' , '#105' );
 
 SELECT * FROM patient ;
 
CREATE TABLE test_report ( 
case_id VARCHAR(50),
 doctor_name VARCHAR(50),
 consult_date DATE, 
 problem_case VARCHAR(50)
 );
 
INSERT INTO test_report VALUES
('#101', 'krishna' , '2003-10-30' , 'HAIR_FALL' ), 
('#102', 'MOURYA' , '2004-11-29' , 'MIGRAN' ),
('#103', 'DHANUSH' , '2026-10-30' , 'BRAIN_INJURY' ),
('#104', 'DHANUSH' , '2020-10-30', 'HEART'), 
('#105' , 'SHETHAN' , '2027-11-22' , 'PRIVAT');

SELECT * FROM test_report ;

drop table test_cases ;

ALTER TABLE test_report
ADD CONSTRAINT fk_patient_test FOREIGN KEY (case_id)
REFERENCES patient(id_code);

ALTER TABLE patient 
ADD CONSTRAINT pk_patient PRIMARY KEY (id_code);

ALTER TABLE  test_report
ADD CONSTRAINT pk_test_report PRIMARY KEY (case_id);