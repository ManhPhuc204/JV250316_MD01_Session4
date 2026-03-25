create schema class
create table class.Students(
    id serial primary key ,
    full_name varchar(50),
    gender varchar(20),
    birth_year varchar(10),
    major varchar(50),
    gpa numeric(3,2)
);

insert into class.Students (id, full_name, gender, birth_year, major, gpa)
VALUES
    (1, 'Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.6),
    (2, 'Trần Thị Bích Ngọc', 'Nữ', 2001, 'Kinh tế', 3.2),
    (3, 'Lê Quốc Cường', 'Nam', 2003, 'CNTT', 2.7),
    (4, 'Phạm Minh Anh', 'Nữ', 2000, 'Luật', 3.9),
    (5, 'Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.6),
    (6, 'Lưu Đức Tài', 'Nam', 2004, 'Cơ khí', NULL),
    (7, 'Võ Thị Thu Hằng', 'Nữ', 2001, 'CNTT', 3.0);
--
insert into class.Students(id,full_name, gender, birth_year, major, gpa)
VALUES (8,'Phan Hoàng Nam', 'Nam', 2003, 'CNTT', 3.8);
--
update class.Students
set gpa = 3.4
where Students.full_name = 'Lê Quốc Cường';
--
delete
from class.Students
where Students.gpa isnull;
--
select *
from class.Students
WHERE major = 'CNTT' and gpa >= 3.0
limit 3;
--
select distinct major
from class.Students;
--
SELECT *
FROM class.Students
WHERE major = 'CNTT'
ORDER BY gpa DESC, full_name ASC;
--
select *
from class.Students
where full_name ilike 'Nguyễn%';
--
select *
from class.Students
where birth_year between 2001 and 2003;