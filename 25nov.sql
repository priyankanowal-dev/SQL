create database customers;

use customers;

 -- not null  not null values 
 -- unique  every value is diffrant
 -- primary key na to unique value hoti h na toh null value hoti 
 -- foreign key create the relation
 -- check 
 -- default  
 
 -- table create krte h toh kese krte h 
 -- exp 
 use abhi;
 show tables;
 
 create database customesr;
 
 create table trainees(
 trainees_id int primary key,
 trainees_name varchar(50),
  score int);
  
  alter table trainees add email varchar(100);
  alter table trainees modify trainees_name varchar(80);
  alter table trainees drop column email;
  
 --  what is tha difference between drop and truncate
 
 drop table  trainees;

 show tables;
 
  -- create a database helth care then create a table by hospital name with 5 culumn and apply diffrant 
create database healthcare;
use healthcare;
create table hospital(
hospital_id int primary key,
patient_name  varchar(50),
patient_id varchar (60) check (patient_id < 100),
city varchar(40) default "sikar",
gender varchar (10) default 'unknown'
);



   -- create a  databese employee in witch are employee id employee name department in salary
   
   create database employees;
   
   use employees;
   
   create table employees(
   employees_id int primary key,
   employees_name varchar(50),
   department_id int ,
   salary int );
   
  
  
   -- departments department_id department name 
   
   create table departments(
   departments_id int primary key,
   departments_name varchar(50) not null);
   
   
   
   -- new column add krna h departments table k andar hayer date
   -- employee department id ko drop krna h
   -- salary  me flot me change krna h
   
   alter table departments add hier_date date ;
   alter table employees drop column department_id;
   alter table employees modify salary float;
   
   
   insert into employees values
(1,"priyanka",5000),
  (2,"palak",6000),
  (3,"pooja",7000),
  (4,"akshay",4000); 
  
  select * from employees;
  
  update employees 
  set salary = salary*1.10
  where employees_id =1;
  
  select * from employees;
  
  delete  from employees
  where employees_id =1;
  
  select *from employees;
   
    
select e.employee_id,e1.employee_name,m.manager_name
from employee as e
join employee as e1
on e1.manager_id=e2.employee_id;

create database basic;
use basic;

create table employee (
employee_id int ,
employee_name varchar(50),
manager_id int);

select * from employee;

insert into employee values
(1,"priyanka",4),
  (2,"palak",3),
  (3,"pooja",1),
  (4,"akshay",null); 
  
  select* from employee;
  
  select e.employee_name as employee_name, e1.employee_name as manager_name
from employee as e
join employee as e1
on e.manager_id=e1.employee_id;

select * from employee;

-- add new cols department and salary in emp table and also insert values into the table
alter table employee add department varchar(50),add salary decimal(10,2);

-- find employee having the same salary



-- find employee earning more than their manager

