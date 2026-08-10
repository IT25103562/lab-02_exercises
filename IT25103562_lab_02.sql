--IT25103562
--Lab02
--create data base
CREATE DATABASE DDD;
USE DDD;

create table emp_IT25103562
(
      eid integer primary key,
      ename varchar(25),
      age int,
      salary float
)

insert into emp_IT25103562 values(1000,'Lakmal',33,90000)
insert into emp_IT25103562 values(1001,'Nadeeka',24,28000)
insert into emp_IT25103562 values(1002,'Amila',26,35000)
insert into emp_IT25103562 values(1003,'Nishani',28,60000)
insert into emp_IT25103562 values(1004,'Krishan',36,95000)
insert into emp_IT25103562 values(1005,'Surangi',37,22000)
insert into emp_IT25103562 values(1006,'Shanika',24,18000)
insert into emp_IT25103562 values(1007,'Amali',21,20000)
insert into emp_IT25103562 values(1008,'Charith',28,35000)
insert into emp_IT25103562 values(1009,'Prasad',40,95000)

create table dept_IT25103562
(
did char(12) primary key,
budget float,
managerId int foreign key references emp_IT25103562
)

insert into dept_IT25103562 values('Academic',900000,1002)
insert into dept_IT25103562 values('Admin',120000,1000)
insert into dept_IT25103562 values('Finance',3000000,1008)
insert into dept_IT25103562 values('ITSD',4500000,1000)
insert into dept_IT25103562 values('Maintenance',40000,1004)
insert into dept_IT25103562 values('SESD',20000,1004)
insert into dept_IT25103562 values('Marketing',90000,1008)

create table works_IT25103562
(
eid int foreign key references emp_IT25103562,
did Char(12) foreign key references dept_IT25103562,
pct_time int,
primary key(eid,did)
)

insert into works_IT25103562 values(1000,'Admin',40)
insert into works_IT25103562 values(1000,'ITSD',50)
insert into works_IT25103562 values(1001,'Admin',100)
insert into works_IT25103562 values(1002,'Academic',100)
insert into works_IT25103562 values(1003,'Admin',20)
insert into works_IT25103562 values(1003,'Academic',30)
insert into works_IT25103562 values(1003,'ITSD',45)
insert into works_IT25103562 values(1004,'Admin',60)
insert into works_IT25103562 values(1004,'Finance',30)
insert into works_IT25103562 values(1006,'Finance',45)
insert into works_IT25103562 values(1006,'Maintenance',52)
insert into works_IT25103562 values(1008,'Maintenance',30)
insert into works_IT25103562 values(1008,'ITSD',30)
insert into works_IT25103562 values(1008,'Finance',35)
insert into works_IT25103562 values(1009,'Admin',100)


SELECT * FROM emp_IT25103562;
SELECT * FROM works_IT25103562;

--Exercise01
--1
--a
SELECT emp_IT25103562.eid,emp_IT25103562.ename,works_IT25103562.did
FROM emp_IT25103562,works_IT25103562
WHERE emp_IT25103562.eid = works_IT25103562.eid

--b
SELECT emp_IT25103562.eid,works_IT25103562.did
FROM emp_IT25103562,works_IT25103562
WHERE emp_IT25103562.eid = works_IT25103562.eid

--c
SELECT emp_IT25103562.ename,works_IT25103562.did  
FROM emp_IT25103562,works_IT25103562
WHERE emp_IT25103562.eid = works_IT25103562.eid

--d
SELECT emp_IT25103562.ename,emp_IT25103562.salary
FROM emp_IT25103562,dept_IT25103562
WHERE emp_IT25103562.eid = dept_IT25103562.managerId
AND dept_IT25103562.budget > 1000000

--e
SELECT emp_IT25103562.ename,works_IT25103562.did
FROM emp_IT25103562,works_IT25103562
WHERE emp_IT25103562.eid = works_IT25103562.eid
AND works_IT25103562.pct_time > 40

--2
--a
SELECT works_IT25103562.did,COUNT(works_IT25103562.eid)AS number
FROM works_IT25103562
GROUP BY works_IT25103562.did

--C
SELECT works_IT25103562.did
FROM works_IT25103562
GROUP BY works_IT25103562.did
HAVING COUNT(works_IT25103562.eid) > 2

--d
SELECT dept_IT25103562.did,COUNT (works_IT25103562.eid)AS number_of_Employees
FROM dept_IT25103562,works_IT25103562
WHERE dept_IT25103562.did=works_IT25103562.did
GROUP BY dept_IT25103562.did
HAVING COUNT(works_IT25103562.eid)>2
ORDER BY number_of_Employees ASC