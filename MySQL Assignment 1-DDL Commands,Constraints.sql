-- Mysql Assignment 1 DDL COMMANDS & Constraints

-- create Database

create database Employee;
use employee;

-- create new tables

create table Departments(
department_id int primary key, 
department_name varchar(25)
);
select * from departments;

create table location(
location_id int primary key,
location_name varchar(25)
);

select * from location;

create table employees(
employee_id int primary key,
employee_name varchar(25),
gender varchar(10),
age int,
hire_date date,
designation char(10),
salary int,
department_id int,
location_id int,
foreign key (department_id) references departments(department_id),
foreign key (location_id) references location(location_id)
);

select * from employees;

-- Alter command
-- Add new column
alter table employees
add column email varchar(30);

-- Modify datatype
alter table employees
modify column designation varchar(30);

-- Drop age
alter table employees
drop column age;

-- Rename hire_date
alter table employees
rename column hire_date to date_of_joining;

-- Rename Table
alter table departments
rename to departments_info;

alter table location
rename to locations;

-- Table Truncation
truncate table employees;

-- Database & Table Dropping 
drop table employees;
drop database employee;

-- Constraints 
-- Recreate Database 
create database employee;  
use employee;

-- Table Recreation with constraints  
create table Departments(
department_id int primary key, 
department_name varchar(25) not null unique
);

create table location(
location_id int primary key auto_increment,
location_name varchar(30) not null unique
);

create table employees(
employee_id int primary key,
employee_name varchar(25) not null,
gender varchar(1) check(gender in ("m","f")),
age int check(age>=18),
hire_date date default(current_date()),
designation varchar(30),
salary int,
department_id int,
location_id int,
foreign key (department_id) references departments(department_id),
foreign key (location_id) references location(location_id)
);

select * from departments;
select * from location;
select * from employees;


