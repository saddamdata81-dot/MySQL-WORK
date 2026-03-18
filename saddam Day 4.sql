use star

SELECT emp_id,
       emp_name,
       salary
FROM employees
WHERE manager_id = 68319;

SELECT emp_id,
       emp_name,
       salary,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS Experience
FROM employees
WHERE manager_id = 68319;

SELECT emp_id,
       emp_name,
       salary,
       TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS Experience
FROM employees
WHERE (salary / 30) > 100;


SELECT emp_name, hire_date
FROM employees
WHERE TIMESTAMPDIFF(MONTH, hire_date, '1999-12-31') < 96;

SELECT *
FROM employees
WHERE salary % 2 = 1;

SELECT *
FROM employees
WHERE salary BETWEEN 100 AND 999;

SELECT *
FROM employees
WHERE month (hire_date) =04;

SELECT *
FROM employees
WHERE day(hire_date) < '19';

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
  OR dep_id=2001
  OR dep_id=3001;

SELECT *
FROM employees
WHERE job_name IN ('CLERK', 'SALESMAN')
  AND dep_id = 2001 or 3001;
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
WHERE FORMAT (hire_date,'MMM') NOT IN ('02');

SELECT hire_date FROM employees;

ALTER TABLE employees 
ADD COLUMN hire_date_new DATE;

UPDATE employees 
SET hire_date_new = DATE_ADD('1970-01-01', INTERVAL hire_date DAY);

SELECT *
FROM employees
WHERE FORMAT (hire_date,'MMM') NOT LIKE 'FEB%';

DESCRIBE employees;

SELECT *
FROM employees
WHERE hire_date BETWEEN '1991-01-01' AND '1991-12-31';

SELECT *
FROM employees
WHERE hire_date BETWEEN '1991-06-01' AND '1991-06-30';

SELECT *
FROM employees
WHERE 12*salary BETWEEN 24000 AND 50000;

SELECT *
FROM employees
WHERE manager_id IN (63679,
                     68319,
                     66564,
                     69000);

SELECT *
FROM employees
WHERE year(hire_date) NOT LIKE '1997';

SELECT e.emp_id,
       e.emp_name,
       e.job_name,
       e.manager_id,
       e.hire_date,
       e.salary,
       e.commission,
       e.dep_id,
       d.dep_name
FROM employees e,
     department d
WHERE e.dep_id = d.dep_id;

SELECT e.emp_name,
       e.job_name,
       (12*e.salary)"Annual Salary",
       e.dep_id,
       d.dep_name,
       s.grade
FROM employees e,
     department d,
     salary_grade s
WHERE e.dep_id = d.dep_id
  AND e.salary BETWEEN s.min_salary AND s.max_salary
  AND (((12*e.salary)>= 60000)
       OR (e.job_name != 'ANALYST'))


SELECT w.emp_name,
       w.job_name,
       w.manager_id,
       w.salary,
       m.emp_name "Manager",
       m.emp_id,
       m.salary "Manager_Salary"
FROM employees w,
     employees m
WHERE w.manager_id = m.emp_id
  AND w.salary > m.salary;

SELECT e.emp_name,
       e.dep_id,
       e.salary,
       e.commission
FROM employees e,
     department d
WHERE e.dep_id = d.dep_id
  AND d.dep_location = 'PERTH'
  AND e.salary BETWEEN 2000 AND 5000;

SELECT s.grade,
       e.emp_name
FROM employees e,
     salary_grade s
WHERE e.dep_id IN (1001,
                   3001)
  AND hire_date < ('1992-12-31')
  AND (e.salary BETWEEN s.min_salary AND s.max_salary
       AND s.grade NOT IN (4));


SELECT w.emp_id,
       w.emp_name,
       w.job_name,
       w.manager_id,
       w.hire_date,
       w.salary,
       w.dep_id,
       m.emp_name
FROM employees w,
     employees m
WHERE w.manager_id = m.emp_id
  AND m.emp_name = 'JONAS';


SELECT e.emp_name,
       e.salary
FROM employees e,
     salary_grade s
WHERE e.emp_name = 'FRANK'
  AND e.salary BETWEEN s.min_salary AND s.max_salary
  AND e.salary = s.max_salary ;



SELECT *
FROM employees
WHERE job_name IN ('MANAGER',
                   'ANALYST')
  AND salary BETWEEN 2000 AND 5000
  AND commission IS NULL;


SELECT e.emp_id,
       e.emp_name,
       e.dep_id,
       e.salary,
       d.dep_location
FROM employees e
JOIN department d ON e.dep_id = d.dep_id
WHERE d.dep_location IN ('PERTH', 'MELBOURNE')
  AND TIMESTAMPDIFF(YEAR, e.hire_date, CURDATE()) > 10;
  
select * from department
join employees
where dep_location = 'PERTH';

SELECT e.emp_id,
       e.emp_name,
       e.dep_id,
       e.salary,
       d.dep_location
FROM employees e,
     department d
WHERE e.dep_id = d.dep_id
  AND d.dep_location IN ('SYDNEY',
                         'MELBOURNE')
  AND year(e.hire_date) = '1991'
  AND e.salary BETWEEN 2000 AND 5000;
  
  SELECT e.dep_id,
       e.emp_id,
       e.emp_name,
       e.salary,
       d.dep_name,
       d.dep_location,
       s.grade
FROM employees e,
     salary_grade s,
     department d
WHERE e.dep_id = d.dep_id
  AND e.salary BETWEEN s.min_salary AND s.max_salary
  AND s.grade IN (3,4,
                  5)
  AND DATEDIFF (YEAR, HIRE_DATE ,getdate()) > 5
  AND (d.dep_name = 'MARKETING'
       AND D.dep_location IN ('MELBOURNE',
                              'PERTH'));


SELECT *
FROM employees w,
     employees m
WHERE w.manager_id = m.emp_id
  AND w.hire_date < m.hire_date;
  
  SELECT *
FROM employees e,
     salary_grade s
WHERE e.salary BETWEEN s.min_salary AND s.max_salary
  AND s.grade = 4;

select * from department
join salary_grade
join employees
where job_name = 'SALESMAN';

SELECT * 
FROM department d
JOIN employees e ON d.dep_id = e.dep_id
JOIN salary_grade sg ON e.salary BETWEEN sg.min_salary AND sg.max_salary
WHERE e.job_name = 'SALESMAN' OR e.dep_id = 3001;
  
SELECT e.emp_name
FROM employees e,
     department d,
     salary_grade s
WHERE e.dep_id = d.dep_id
  AND d.dep_name IN ('PRODUCTION',
                     'AUDIT')
  AND e.salary BETWEEN s.min_salary AND s.max_salary
  AND e.emp_name NOT IN ('MARKER',
                         'ADELYN')
  AND YEAR(hire_date) >'1991';
  
  
  
SELECT * 
FROM employees 
ORDER BY salary ASC;


SELECT *
FROM employees
ORDER BY dep_id ASC,
         job_name DESC;

SELECT emp_id,
       emp_name,
       salary Monthly_Salary,
       salary/30 Daily_Salary,
       12*salary Anual_Salary
FROM employees
ORDER BY Anual_Salary ASC;


