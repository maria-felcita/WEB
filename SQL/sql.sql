create database Company;

use Company;

create table employee(
eid int primary key,
full_name varchar(100),
age int
);

create database std_db;
use std_db;

create table std_table(
col_id int
);

create database clg_db;
use clg_db;

create table clg_table(
c_id int
);

drop database std_db;
drop table std_table;

create database story;

use story;
create table order_items(
order_id int,
product_id int,
quantity int
);

create table products(
id int,
merchant_id int,
name varchar(100),
price int,
status varchar(100),
created_at varchar(100)
);

create table orders(
id int,
user_id int,
status varchar(100),
created_at varchar(100)
);

create table merchants(
id int,
merchant_name varchar(100),
admin_id int,
country_code int,
created_int varchar(100)
);

create table users(
id int,
full_name varchar(100),
email varchar(100),
gender varchar(100),
data_of_birth varchar(100),
country_code int,
created_at varchar(100)
);

create table countries(
code int,
name varchar(100),
continent_name varchar(100)
);

create database data;

use data;

create table customer(
customerID int primary key,
Firstname varchar(100),
Lastname varchar(100),
Email varchar(100)
);

create table category(
categoryID int primary key
);

create table Order(
OrderID int primary key,
Custom int foreign key,
OrderID date
);


create table oderdetail(
OrderID int ,
ProductID int ,
Quantity int
);

create database school;
use school;
drop database school;

create database students;
use students;

create table students(
id int,
full_name varchar(100),
age int,
salary int
);

alter table students
add column location varchar(100);

alter table students
add constraint primary key(id);

alter table students
modify full_name int;

alter table students
modify location int;

alter table students
rename column age to students_age;

alter table students rename to students_new;

alter table students_new
drop salary;

alter table students_new
modify location varchar(100);

alter table students_new
modify students_age int;

alter table students_new
modify full_name varchar(100);

create database regions;

use regions;

create table dim_region(
id int,
region varchar(100)
);

create table dim_population(
id int,
pop varchar(100)
);

create table dim_country(
id int,
country varchar(100),
ctry_cd varchar(100),
region_id int,
pop_id int
);

create table dim_virus_family(
id int,
name varchar(100)
);

create table dim_transmission(
id int,
type varchar(100)
);

create table dim_virus(
id int,
name varchar(100),
family_id int,
type_id int,
infect_rate float
);

create table fact_pandemic(
dates_id int,
virus_id int,
location_id int,
cases_cnt int,
new_cases_per1M int,
recovered_cnt int,
death_cnt int
);








create database rand;

use rand;

create table employee(
id int,
full_name varchar(100),
joining_date date
);

select * from employee;

insert into employee 
values (2, "xyz", "2026-20-02");

insert into employee(id, full_name)
values (2, "xyz");

insert into employee
values (2, "xyz","2026-04-12"),(3, "xyp","2026-05-30");


create database Dept;
use Dept;
create table departments(
id int primary key,
dep_name varchar(100) unique,
location varchar(100)
);


insert into departments
values (1, "RD", "Ben"),
(2, "FD", "Chn"),
(3, "SD", "Mys"),
(4, "QD", "Pune");

select * from departments;

update departments
set location = "Mumbai"
where id = 4;

update departments;
set location = "Hyd"
where id = 2;

select * from departments;

update departments
set dep_name = "R&D", location = "Bengalore"
where dep_name = "RD";

delete from departments
where id = 4;

-- truncate 
-- deletes all the rows 
truncate table departments;



