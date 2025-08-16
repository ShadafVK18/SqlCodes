Create database college;

use college;

CREATE TABLE student(
rollno INT primary KEY,
name varchar(50),
marks int NOT NULL,
grade varchar(1),
city varchar(20)
);

use day1;

select * from student;

INSERT INTO student (rollno, name, marks, grade, city) values
(101,"anil", 78, "C", "PUNE"),
(102,"Bhumika", 93, "C", "MUMBAI"),
(103,"chetan", 85, "B", "MUMBAI"),
(104,"Dhruv", 96, "A", "DELHI"),
(105,"emanuel", 12, "F", "DELHI"),
(106,"farah", 82, "B", "DELHI");

use prac;



Select * from student;
Select rollno, name, city from student;
SELECT distinct city from student;

select * from student 
where marks <80;

select * from student 
where marks between 86 and 93;

select * from student 
where city in ("delhi", "west");

select * from student 
where city not in("mumbai") limit 2;

select * from student 
where city ="Delhi" limit 2;

select * from student order by marks DESC limit 3;
use  prac;


select city, avg(marks)
from student
group by city
order by city desc;


select city, avg(marks) 
from student 
group by city ;

select city, avg(marks) 
from student 
group by city 
order by city  ;

Select grade 
from student 
group by grade;


Select grade, count(name)
from student 
group by grade;

Select grade, count(name)
from student 
group by grade
Order by grade;




select city,name,marks
from student 
where city="delhi" and marks>80
order by marks desc;

select city, count(name), marks
from student
group by city 
order by marks desc;

select grade, avg(marks),count(name)
from student
group by grade
order by avg(marks) desc
limit 2;

select city, avg(marks)
from student
group by city
having avg(marks)>80
order by avg(marks) desc;

select name,city 
from student
where marks>80
group by city;


#UPDATE AND DELETE
	
select * from student;

update student
set grade = "E" 
where rollno =104;

update student 
set city = "Asansol"
where rollno = 104; 


delete from student
where rollno = 104;




# USE OF ALTER
use prac;
select * from student;

Alter table student 
add column age int;

Alter table student
drop column age;

alter table bacche 
Rename to student;

alter table student
change column state city varchar(50);

alter table student 
modify column grade varchar(1);


Truncate table student;