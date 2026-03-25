-- constraints

create database const;
use const;

-- Not Null
create table constraints(
id int not null
);

insert into constraints values (null);
select * from constraints;
drop table const;

-- Unique
create table constraints(
id int unique
);

insert into constraints values(1);
insert into constraints values(2);
insert into constraints values(null);
select * from constraints;
drop table constraints;

create table constraints(
id int unique
);

insert into constraints values (1);
insert into constraints values (2);
insert into constraints values (null);
select * from constraints;
drop table constraints;

create table const(
id int unique
);
insert into const values (1);
insert into const values (2);
insert into const values (null);
select * from const;
drop table const;

-- check
create table constraints(
id int check(id > 10 and id < 100)
);
-- email varchar(100) check(email like '%@%.%')

insert into constraints values (1);
insert into constraints values (20);
select * from constraints;
drop table constraints;


drop table constraints;

-- default
create table constraints(
id int default(999),
full_name varchar(100)
);
insert into constraints(id, full_name) values (1,"abc");
insert into constraints(id, full_name) values (1,"xyz");
select * from constraints;
drop table constraints;

create table constraints(
id int primary key auto_increment,
full_name varchar(100)
);
insert into constraints(id, full_name) values (1,"abc");
insert into constraints(id, full_name) values (1,"xyz");
select * from constraints;
drop table constraints;

drop table constraints;

-- Auto_Increment
create table constraints(
id int primary key auto_increment,
full_name varchar(100)
);
insert into constraints(id, full_name) values (1,"abc");
insert into constraints(id, full_name) values (2,"xyz");
select * from constraints;
drop table constraints;


-- Surragate key
create table constraints(
id int primary key,
full_name varchar(100),
custom_logic varchar(100) as (concat(id, "-", full_name)) stored
);
insert into constraints(id, full_name) values (1,"pqr");
select * from constraints;
drop table constraints;

-- foreign key
create table departments(
dept_id int primary key,
dept_name varchar(100)
);
drop table departments;

-- foreign key
create table departments(
dept_id int primary key,
dept_name varchar(100)
);

create table employee(
emp_id int primary key,
full_name varchar(100),
location varchar(100),
d_id int,
foreign key(d_id) references
departments(dept_id)
);
insert into departments values(1, "aaa"), (2,"kkk");
select * from departments;

insert into employee values(1001, "abc", "den", 1);
select * from employee;

-- composite key
create table students(
sid int primary key,
full_name varchar(100)
);

create table courses(
cid int primary key,
course_name varchar(100)
);

create table course_details(
sid int,
cid int,
primary key(sid, cid),
foreign key(sid) references students(sid),
foreign key(cid) references courses(cid)
);
 select * from course_details;



