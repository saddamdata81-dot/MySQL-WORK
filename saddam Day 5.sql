use star;
select * from employees join department;
SELECT dep_id,
       job_name,
       count(*)
FROM employees
GROUP BY dep_id,
         job_name;


SELECT dep_id,
       count(*)
FROM employees
GROUP BY dep_id
HAVING count(*) >= 2;SELECT s.grade,
       count(*),
       max(salary)
FROM employees e,
     salary_grade s
WHERE e.salary BETWEEN s.min_salary AND s.max_salary
GROUP BY s.grade;


SELECT s.grade,
       count(*),
       max(salary)
FROM employees e,
     salary_grade s
WHERE e.salary BETWEEN s.min_salary AND s.max_salary
GROUP BY s.grade;

SELECT dep_id,
       count(*)
FROM employees
GROUP BY dep_id
HAVING count(*)<4;

SELECT d.dep_name,
       count(*)
FROM employees e,
     department d
WHERE e.dep_id = d.dep_id
GROUP BY d.dep_name
HAVING count(*) >= 2;


SELECT emp_id,
       count(*)
FROM employees
GROUP BY emp_id;

SELECT count(*),
       avg(salary),
       dep_id,
       job_name
FROM employees
GROUP BY dep_id,
         job_name;

SELECT *
FROM employees
WHERE emp_name LIKE '%S'
  AND LENGTH(TRIM(emp_name)) = 6;
  
  SELECT *
FROM employees
WHERE emp_name LIKE '%S%'
  AND LENGTH(TRIM(emp_name)) = 6;
  
  SELECT *
FROM employees
WHERE emp_name BETWEEN 'S' AND 'T'
  AND LENGTH(TRIM(emp_name)) = 6;
  
   SELECT *
FROM employees
WHERE emp_name LIKE '%Sa%'

#uplord CSV#;
 
create table HOS(

Hospital_Name varchar 100 not null primary key,
Location varchar 250 not null,
Department varchar 100 not null,
Doctors Count int not null,
Patients Count int not null,
Admission_Date date,
Discharge_Date date,
Medical_Exp numeric(10,2)
);

CREATE TABLE HOS (
	Hos_ID int not null primary key ,
    Hospital_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(250) NOT NULL,
    Department VARCHAR(100) NOT NULL,
    Doctors_Count INT NOT NULL,
    Patients_Count INT NOT NULL,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Exp NUMERIC(10,2)
);

drop table hos;
CREATE TABLE HOS (
    Hos_id INT,
    Hospital_name VARCHAR(100),
    Location VARCHAR(100),
    Department VARCHAR(100),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Exp DECIMAL(10,2)
);
select * from hos
where Hos_id ='110' and medical_exp > '20000';

SELECT COUNT(*) FROM HOS;

select sum(medical_exp)
from HOS;


SELECT AVG(medical_exp)
FROM HOS
WHERE Hos_id = 111;

CREATE VIEW Hospital_Summary AS
SELECT 
    Hospital_name,
    Location,
    Department,
    Doctors_Count,
    Patients_Count
FROM HOS;

-- Use the view
SELECT * FROM Hospital_Summary;


CREATE VIEW Hospital_exp AS
SELECT 
	hospital_name,
    medical_exp
from hos;   



select * from hos 
where hos_id and medical_exp;

SELECT * FROM HOS 
WHERE hos_id = 101 AND medical_exp > 30000;

