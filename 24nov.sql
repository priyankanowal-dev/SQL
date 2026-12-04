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



  