drop table  if exists employees;
drop table if exists department;
drop table  if exists salary_grade;

create table department ( 
  dep_id     Int,  
  dep_name    varchar(14),  
  dep_location        varchar(15),  
  constraint pk_department_dep_id  primary key (dep_id)  
);

create table employees(  
  emp_id    Integer,  
  emp_name   varchar(15),  
  job_name   varchar(10),  
  manager_id Integer ,  
  hire_date date,  
  salary      decimal (10,2),  
  commission     decimal (7,2),  
  dep_id   Int,  
  constraint pk_employees_emp_id  primary key (emp_id),  
  constraint fk_employees_dep_id foreign key (dep_id ) references department (dep_id)  
); 


create table salary_grade(  
  grade    Integer  ,  
  min_salary  integer,  
  max_salary  integer
);

insert into department values (1001,'FINANCE', 'SYDNEY');
insert into department values (2001,'AUDIT', 'MELBOURNE');
insert into department values (3001,'MARKETING', 'PERTH');
insert into department values (4001,'PRODUCTION', 'BRISBANE');


insert into employees values (68319, 'KAYLING', 'PRESIDENT',NULL,'1991-11-18', 6000,NULL,1001);
insert into employees values (66928, 'BLAZE', 'MANAGER',68319,'1991-05-01', 2750,NULL,3001);
insert into employees values (67832, 'CLARE', 'MANAGER',68319,'1991-06-09', 2550,NULL,1001);
insert into employees values (65646, 'JONAS', 'MANAGER',68319,'1991-04-02', 2957,NULL,2001);
insert into employees values (64989, 'ADELYN', 'SALESMAN',66928,'1991-02-20', 1700,400,3001);
insert into employees values (65271, 'WADE', 'SALESMAN',66928,'1991-02-22', 1350,600,3001);
insert into employees values (66564, 'MADDEN', 'SALESMAN',66928,'1991-09-28', 1350,1500,3001);
insert into employees values (68454, 'TUCKER', 'SALESMAN',66928,'1991-09-08', 1600,0,3001);
insert into employees values (68736, 'ADNRES', 'CLERK',67858,'1997-05-23', 1200,NULL,2001);
insert into employees values (69000, 'JULIUS', 'CLERK',66928,'1991-12-03', 1050,NULL,3001);
insert into employees values (69324, 'MARKER', 'CLERK',67832,'1992-01-23', 1400,NULL,1001);
insert into employees values (67858, 'SCARLET', 'ANALYST',65646,'1997-04-19', 3100,NULL,2001);
insert into employees values (69062, 'FRANK', 'ANALYST',65646,'1991-12-03', 3100,NULL,2001);
insert into employees values (63679, 'SANDRINE', 'CLERK',69062,'1990-12-18', 900,NULL,2001);

insert into salary_grade values (1,800,1300);
insert into salary_grade values (2,1301,1500);
insert into salary_grade values (3,1501,2100);
insert into salary_grade values (4,2101,3100);
insert into salary_grade values (5,3101,9999);



SELECT salary
FROM employees;

SELECT DISTINCT job_name 
FROM employees;

SELECT concat (emp_name,'   ' ,job_name) AS "Employee & Job"
FROM employees ;

SELECT emp_name,
       format (1.15*salary,'C') AS " Revised Salary"
FROM employees;

SELECT concat (emp_name,' (', lower(job_name),') ') AS "Employee"
FROM employees;

SELECT *
FROM employees
WHERE dep_id NOT IN (2001);

SELECT *
FROM employees
WHERE hire_date<('1991-1-1');

SELECT avg(salary)
FROM employees
WHERE job_name = 'ANALYST';

SELECT *
FROM employees
WHERE emp_name = 'BLAZE';

SELECT *
FROM employees
WHERE commission>salary;

SELECT *
FROM employees
WHERE (1.25*salary) > 3000;

SELECT emp_name
FROM employees
WHERE LENGTH(emp_name) = 6;

SELECT *
FROM employees
WHERE month(hire_date)=01;

SELECT e.emp_name + '  works for  ' + m.emp_name
FROM employees e,
     employees m
WHERE e.manager_id = m.emp_id;

Select * from employees
WHERE job_name = 'CLERK';

select * from department;
select * from employees;
select * from salary_grade;

SELECT *
FROM employees
WHERE salary > 4000;

SELECT *
FROM employees
WHERE salary <3000;

SELECT emp_name,
       job_name,
       salary
FROM employees
WHERE job_name = 'ANALYST';

 SELECT *
FROM employees
WHERE year(hire_date) = '1991';

SELECT e.emp_id,
       e.emp_name,
       e.hire_date,
       e.salary
FROM employees e
WHERE hire_date <'1991-04-01';


SELECT emp_id,
       emp_name,
       salary
FROM employees
WHERE manager_id=68319;

SELECT emp_id,
       emp_name,
       salary
       
FROM employees
WHERE (salary/30)>100;

SELECT emp_name, hire_date
FROM employees
WHERE DATE_ADD(hire_date, INTERVAL 96 MONTH) > '1999-12-31';

SELECT *
FROM employees
WHERE salary % 2 = 1;

UPDATE employees
SET commission = '500'
WHERE emp_name = 'Jonas';

SELECT *
FROM employees
WHERE salary BETWEEN 100 AND 999;

SELECT *
FROM employees
WHERE month (hire_date) =04;

SELECT *
FROM employees
WHERE day(hire_date) = '18';

SELECT *
FROM employees
WHERE job_name = 'SALESMAN'
  AND TIMESTAMPDIFF(MONTH, hire_date, CURDATE()) > 10;

SELECT *
FROM employees
WHERE year(hire_date) = '1991'
  AND (dep_id =3001
       OR dep_id =1001);

SELECT *
FROM employees
WHERE dep_id=1001
  OR dep_id=2001;

SELECT *
FROM employees
WHERE emp_id=67832
  OR emp_id=69324;

SELECT *
FROM employees
WHERE job_name ='CLERK'
  AND dep_id = 3001;

SELECT emp_id,
       emp_name,
       salary,
       job_name
FROM employees
WHERE 12*(salary+commission) < 34000
  AND commission IS NOT NULL
  AND commission < salary
  AND job_name = 'SALESMAN'
  AND dep_id = 3001;

SELECT *
FROM employees
WHERE job_name IN ('CLERK','MANAGER');

SELECT *
FROM employees
WHERE FORMAT (hire_date,'MMM') NOT IN ('FEB');

SELECT *
FROM employees
WHERE hire_date BETWEEN '1991-01-01' AND '1991-12-31';

