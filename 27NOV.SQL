create database subquery_practice;

use subquery_practice;

create table employe ( emp_id int primary key,
emp_name varchar(50),
department varchar(50),
salary int,
manager_id int);

insert into employe value
(1, 'ansh', 'it', 25000, 3),
(2, 'akash', 'hr', 50000, 5),
(3, 'ayush', 'It', 60000, 6),
(4, 'ankit', 'finance', 45000, 7),
(5, 'anish', 'It', 55000, null ),
(6, 'amit', 'finance', 75000, 8),
(7, 'aman', 'hr', 30000, 4),
(8, 'ankur', 'marketing', 25000, null),
(9, 'anurag', 'hr', 20000, 2),
(10, 'akku', 'marketing', 35000, 1);

select * from employe;

-- 1. Find employees earning more than the average salary.
 select emp_name from employe
 where salary > (select avg(salary) from employe);
 
-- 2. Find the employee who earns the maximum salary.
select emp_name from employe
where salary = (select max(salary) from employe );

-- 3. Find employees earning less than the minimum salary of the IT department.
select emp_name from employe
where salary < (select min(salary) from employe where department = 'it');

-- 4. Find employees working in the same department as Amit.
select emp_name from employe
where department = (select department from employe where emp_name = 'amit');

-- 5. Find employees whose salary is equal to the average salary of all employees.
select emp_name from employe
where salary = (select avg(salary) from employe);

-- 6. Find the names of employees working in the HR department using a subquery.
select emp_name from employe
where emp_name in (select emp_name from employe where department = 'hr');

-- 7. Find employees earning more than Rahul.
select salary from employe 
where salary >(select salary from employe where emp_name="anish");

-- 8. Find employees who earn the second-highest salary.
select* from employe
where salary =(select max(salary)from employe where salary <(select max(salary)from employe));


-- 9. Find employees working in departments where at least one employee earns more than 70,000.
select *from Employe
where Department in(select Department from Employe where Salary > 70000
);

select * from employe;

-- 10. Find employees who do not work in the same department as Amit or Rahul.

select * from Employe where Department not in
(select department from employe where emp_name in ('Amit', 'ankur')
);


-- 11. Find employees earning more than ANY employee in the HR department.
select *from employe
where salary > any
(select salary from employe where department = 'HR'
);

-- 12. Find employees earning more than ALL employees in the HR department.
select * from employe
where salary > all
(select salary from employe where department = 'HR'
);
-- 13. Find departments that have employees earning more than 60,000.
select distinct Department from employe
where salary > 60000;

-- 14. Find employees whose department has more than 2 employees.
select  * from employe
where department in
(select department from Employe group by department having count(*) > 2
);

-- 15. Find employees whose salary is greater than the salary of any employee in Finance.

select *from employe
where salary > any
(select salary from employe where department = 'finance'
);
-- 16. Find employees whose salary is greater than every employee in Marketing.
select *from employe
where salary > any
(select salary from employe where department = 'marketing'
);