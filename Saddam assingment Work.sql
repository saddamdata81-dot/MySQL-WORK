use assingment 
Select * from employees;
Select Salary From employees;
select distinct job_name From Employees;

Select Salary From Employees where salary <=2000;
Select * From Employees where salary between 2000 and 4000;
Select * From Employees where Job_name Like ("MANAGER");
Select * From Employees where commission is null
UPDATE employees
Alter table Employees Rename Salary To Wages;
SET commission = 451
WHERE emp_id = 63679;
 update employees Set Job_name = "Boss" where emp_id =68319;
 Alter TABLE Employees Rename Column Salary To Wages;
 Alter TABLE Employees Rename Column Wages To Salary;
 Alter Table employees Add Sr_no int;
Select * from employees;
update employees set commission = 555 where emp_id = 65646;
SELECT emp_name,
       format (1.15*salary,'C') AS " Revised Salary"
FROM employees;

SELECT concat (emp_name,' (', lower(job_name),') ') AS "Employee"
FROM employees;
Select * From Employees Where emp_name Like "a%";


Select * from Employees Where job_name NOt In  ('salesman','boss')