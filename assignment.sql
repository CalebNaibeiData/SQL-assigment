create schema nairobi_academydbs ;

set search_path = nairobi_academy ;



create table students (
student_id INT primary key,
first_name VARCHAR (50) not null,
Last_name VARCHAR (50) not null,
gender VARCHAR (1) ,
date_of_birth DATE,
class VARCHAR (10) ,
city VARCHAR (50));


create table subjects(
subject_id INT primary key,
subject_name VARCHAR (100) not null,
department VARCHAR (50)not null unique, 
teacher_name VARCHAR (100),
credits INT );

CREATE TABLE exam_results (
    result_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    marks INT NOT NULL, 
    exam_date DATE,
    grade VARCHAR(2),
    
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);


alter table students
add column phone_number VARCHAR (20);

alter table subjects
rename column credits to credit_hours ;

alter table students 
drop column phone_number


INSERT INTO students (student_id, first_name, last_name, gender, date_of_birth, class, city)
VALUES
(1,'Amina','Wanjiku','F','2008-03-12','Form 3','Nairobi'),
(2,'Brian','Ochieng','M','2007-07-25','Form 4','Mombasa'),
(3,'Cynthia','Mutua','F','2008-11-05','Form 3','Kisumu'),
(4,'David','Kamau','M','2007-02-18','Form 4','Nairobi'),
(5,'Esther','Akinyi','F','2009-06-30','Form 2','Nakuru'),
(6,'Felix','Otieno','M','2009-09-14','Form 2','Eldoret'),
(7,'Grace','Mwangi','F','2008-01-22','Form 3','Nairobi'),
(8,'Hassan','Abdi','M','2007-04-09','Form 4','Mombasa'),
(9,'Ivy','Chebet','F','2009-12-01','Form 2','Nakuru'),
(10,'James','Karluki','M','2008-08-17','Form 3','Nairobi');

  

ALTER TABLE subjects
DROP CONSTRAINT subjects_department_key;


SET search_path TO nairobi_academy;

SELECT * FROM subjects;



INSERT INTO subjects (subject_id,subject_name,department,teacher_name,credit_hours)
VALUES 
(1,'Mathematics','Sciences','Mr. Njoroge',4),
(2,'English','Languages','Mr. Odhiambo',3),
(3,'Biology','Sciences','Ms. Otieno',4),
(4,'History','Humanities','Mr. Waweru',3),
(5,'Kiswahili','Languages','Ms. Nduta',3),
(6,'Physics','Sciences','Mr. Kamande',4),
(7,'Geography','Humanities','Ms. Chebet',3),
(8,'Chemistry','Sciences','Ms. Muthoni',4),
(9,'Computer Studies','Sciences','Mr. Oduya',3),
(10,'Business Studies','Humanities','Ms. Wangari',3);


 
SET search_path TO nairobi_academy;

SELECT * FROM exam_results;

INSERT INTO exam_results (result_id, student_id, subject_id, marks, exam_date, grade)
VALUES
(1, 1, 1, 78, '2024-03-15', 'B'),
(2, 1, 2, 85, '2024-03-16', 'A'),
(3, 2, 1, 92, '2024-03-15', 'A'),
(4, 2, 3, 55, '2024-03-17', 'C'),
(5, 3, 2, 49, '2024-03-16', 'D'),
(6, 3, 4, 71, '2024-03-18', 'B'),
(7, 4, 1, 88, '2024-03-15', 'A'),
(8, 4, 6, 63, '2024-03-19', 'C'),
(9, 5, 5, 39, '2024-03-20', 'F'),
(10, 6, 9, 95, '2024-03-21', 'A');



select * from exam_results;

SET search_path TO nairobi_academy;


SELECT 'students' AS table_name, COUNT(*) FROM students
UNION ALL
SELECT 'subject' AS table_name, COUNT(*) FROM  subjects
UNION ALL
SELECT 'exam_results' AS table_name, COUNT(*) FROM exam_results;



update students
set city = 'Nairobi'
where student_id = 5;

update exam_results
set marks = 59
where result_id = 5;


delete from exam_results
where result_id = 9 ;
   

SET search_path TO nairobi_academy;

SELECT *
FROM students
WHERE class = 'Form 4';

SET search_path TO nairobi_academy;

select * 
from subjects
where department = 'Sciences' ;



select *
from exam_results
where marks > 70 ;



select *
from students
where gender = 'F' ;


select *
from students
where class = 'Form 3' and city = 'Nairobi' ;


select *
from students
where class ='Form 2' or class = 'Form 4' ;


select *
from exam_results
where marks between 50 and 80 ;


SELECT *
FROM exam_results
WHERE exam_date BETWEEN '2024-03-15' AND '2024-03-18';


select *
from students
where city = 'Nairobi'or city = 'Mombasa' or city = 'Kisumu' ;

select *
from students
WHERE class NOT IN ('Form 2', 'Form 3');


SELECT *
FROM students
WHERE first_name LIKE 'A%'OR first_name LIKE 'E%';

SELECT *
FROM subjects
WHERE subject_name LIKE '%Studies%'; 

select count (*) as Form3_students
from students
where class ='Form 3';

select count (*) as mark_70_and_above
from exam_results
where marks >= 70 ;



select 
 result_id,
 student_id,
 marks,
 case 
	 when marks >= 80 then 'Distinction'
     when marks >= 60 then 'Merit'
     when marks >= 40 then 'Pass'
     else 'Fail'
 end as Perfomance
from exam_results ;

   
select 
 first_name,
 last_name,
 class,
 case
 	when class in ('Form 3','Form 4' )then 'Senior'
 	Else 'Junior'
 end as Student_level
 from students ;


 
 



