create database edu_pro;
use edu_pro;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10,2) check (salary >= 0)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date,
    gender varchar(10)
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int check (credits > 0),
    tuition_fee decimal(10,2) check (tuition_fee >= 0),
    foreign key (teacher_id) references teachers(id)
);

create table enrollments (
    id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    date date default current_timestamp,
    score decimal(5,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);
 
 -- Dữ liệu giáo viên 
insert into teachers (full_name, salary) values
('nguyen van a', 15000000),
('tran thi b', 18000000),
('le van c', 20000000);


-- Dữ liệu học sinh
insert into students (full_name, date_of_birth, gender) values
('nguyen a', '2000-01-01', 'male'),
('tran b', '2001-02-02', 'female'),
('le c', '2000-03-03', 'male'),
('pham d', '2002-04-04', 'female'),
('hoang e', '2001-05-05', 'male'),
('vu f', '2000-06-06', 'female'),
('do g', '2002-07-07', 'male'),
('bui h', '2001-08-08', 'female'),
('dang i', '2000-09-09', 'male'),
('ngo k', '2002-10-10', 'female');

-- Dữ liệu khóa học
insert into courses (course_name, teacher_id, credits, tuition_fee) values
('java core', 1, 3, 2000000),
('sql basic', 2, 2, 1500000),
('web development', 3, 4, 2500000),
('python', 1, 3, 2200000),
('data analysis', 2, 3, 2400000),
('ai intro', null, 4, 3000000);

-- Dữ liệu đăng kí
insert into enrollments (student_id, course_id, date, score) values
(1,1,'2026-04-01',8.5),
(2,1,'2026-04-01',7.0),
(3,2,'2026-04-02',9.0),
(4,2,'2026-04-02',6.5),
(5,3,'2026-04-03',8.0),
(6,3,'2026-04-03',7.5),
(7,4,'2026-04-04',9.2),
(8,4,'2026-04-04',null),
(9,5,'2026-04-05',8.8),
(10,5,'2026-04-05',null),
(1,6,'2026-04-06',7.5),
(2,3,'2026-04-06',6.8),
(3,4,'2026-04-07',8.3),
(4,5,'2026-04-07',7.9),
(5,1,'2026-04-08',8.1);

-- Thêm bộ môn
alter table teachers
add subject varchar(50);

update teachers
 set subject = 'it'
 where id in (1,2);
 
update teachers 
set subject = 'math' 
where id = 3;

-- Tăng lương thêm 10% 
update teachers
set salary = salary * 1.1
where subject = 'it';

