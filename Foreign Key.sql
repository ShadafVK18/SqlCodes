create database fkey;
use fkey;

# parent table
create TABLE dept(
	id int primary key,
    name varchar(50)
);



# Foreign key table or child table 
create TABLE teacher(
	id int primary key,
    name varchar(50),
    dept_id int,
    FOREIGN KEY (dept_id) REFERENCES dept(id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

drop table teacher;

INSERT into dept 
values 
(101, "English"),
(102, "IT");
 
 select * from dept;
 select * from teacher;
 
 INSERT INTO teacher
 values
 (1, "Adam", 101),
 (2, "Eve", 102);
 
 #update data
 
 update dept
 set id = 103
 where id = 102;
 
 update dept
 set id = 111
 where id = 101;