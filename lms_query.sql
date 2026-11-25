create database lms;

show tables;
create table users (
    id int primary key auto_increment,
    username varchar(255),
    password varchar(255),
    role varchar(50),
    is_active boolean
);

create table address (
    id int primary key auto_increment,
    city varchar(100),
    state varchar(100),
    zipcode varchar(20)
);

create table contact (
    id int primary key auto_increment,
    main_phone varchar(20),
    alternate_phone varchar(20),
    main_email varchar(255),
    alternate_email varchar(255)
);

create table learner (
    id int primary key auto_increment,
    name varchar(255),
    user_id int,
    address_id int,
    contact_id int,

    foreign key (user_id) references users(id),
    foreign key (address_id) references address(id),
    foreign key (contact_id) references contact(id)
);

create table instructor (
    id int primary key auto_increment,
    name varchar(255),
    salary decimal(10,2),
    user_id int,
    contact_id int,

    foreign key (user_id) references users(id),
    foreign key (contact_id) references contact(id)
);

create table course (
    id int primary key auto_increment,
    name varchar(255),
    fee decimal(10,2),
    instructor_id int,

    foreign key (instructor_id) references instructor(id)
);

create table learner_course (
    learner_id int,
    course_id int,
    date_of_enroll date,
    amount_paid decimal(10,2),
    coupon varchar(100),
    discount decimal(10,2),

    primary key (learner_id, course_id),

    foreign key (learner_id) references learner(id),
    foreign key (course_id) references course(id)
);


create table department (
    id int primary key auto_increment,
    name varchar(255)
);

create table learning_track (
    id int primary key auto_increment,
    name varchar(255)
);

alter table course
add column department_id int,
add column learning_track_id int;

alter table course
add foreign key (department_id) references department(id),
add foreign key (learning_track_id) references learning_track(id);

alter table learning_track
add column description text,
add column duration int,
add column duration_unit varchar(20),
add column level varchar(50),
add column is_active boolean default true;

alter table learning_track
rename column name to course_name;

describe users;
SELECT * FROM instructor;
SELECT * FROM learner;
insert into users (username,password,role) values ("harsha","harsha@123","learner");
insert into contact (main_phone,main_email) values ("1234567","harsha@gmail.com");
insert into address (city) values ("tiruppur");
insert into learner (name,user_id,contact_id,address_id) values ("harsha",1,1,1);

insert into users (username,password,role) values ("varsha","varsha@123","instructor");
insert into contact (main_phone,main_email) values ("123341212","varsha@gmail.com");
insert into address (city) values ("london");
insert into instructor (name,salary,user_id,contact_id) values ("varsha",12000,2,2);
select * from instructor;


describe learner;
alter table learner modify column address_id int null;
alter table learner drop foreign key learner_ibfk_2;

ALTER TABLE learner
ADD CONSTRAINT fk_learner_address1
FOREIGN KEY (address_id)
REFERENCES address(id)
ON DELETE SET NULL;

delete from address where id=1;
select * from learner;

alter table learner drop foreign key learner_ibfk_1;

alter table learner add constraint `learner_ibfk_1` foreign key (`user_id`) references `lms`.`users`(`id`) on delete cascade;

delete from users where id=1;

insert into contact (main_phone,main_email) values ("213343254","test@gmail.com");
select * from contact;
update learner set contact_id =5 where id=5;
select * from learner;

INSERT INTO learner
(name, user_id, address_id, contact_id)
VALUES
('Varsha', 2, 2, 2);

select * from learner l,users u where u.id=l.user_id;

select l.name,c.main_phone,c.main_email 
from learner l ,contact c 
where c.id=l.contact_id;

select l.name,c.main_phone,c.main_email,a.city 
from learner l ,contact c ,address a 
where c.id=l.contact_id and a.id=l.address_id;

select * from address;
select l.name,c.main_phone,c.main_email,c.alternate_phone,a.state 
from learner l ,contact c ,address a 
where c.id=l.contact_id and a.id=l.address_id;

select l.id,l.name,c.main_phone,c.main_email,u.username,u.is_active,a.city 
from learner l,contact c,users u,address a 
where l.user_id =u.id and l.contact_id=c.id and l.address_id=a.id;

UPDATE learner
SET address_id = NULL
WHERE id = 2;

select l.id,l.name,c.main_phone,c.main_email,u.username,u.is_active,a.city 
from learner l,contact c,users u,address a 
where l.user_id = u.id AND l.contact_id = c.id AND l.address_id = a.id;

select l.id,l.name,c.main_phone,c.main_email,u.username,u.is_active,a.city 
from learner l join users u on l.user_id=u.id 
join contact c on l.contact_id=c.id 
join address a on l.address_id=a.id;

select l.id,l.name,c.main_phone,c.main_email,u.username,u.is_active,a.city 
from learner l join users u on l.user_id=u.id 
join contact c on l.contact_id=c.id 
right join address a on l.address_id=a.id;

select l.id,l.name,c.main_phone,c.main_email,u.username,u.is_active,a.city 
from learner l join users u on l.user_id=u.id 
left join contact c on l.contact_id=c.id 
join address a on l.address_id=a.id;

select l.id,l.name,c.main_phone,c.main_email,u.username,
case u.is_active
when 1 then 'enabled'
when 0 then 'disabled'
else 'unknown'
end
as learner_status,coalesce(a.city,'not provided')as city
from learner l
join users u on l.user_id=u.id
join contact c on l.contact_id=c.id
left join address a on l.address_id=a.id;
select * from course;
insert into users (username,password,role) values ("albus","albus@123","instructor");
insert into contact (main_phone,main_email) values ("13445435","albus@gmail.com");

insert into users (username,password,role) values ("serverus","serverus@123","instructor");
insert into contact (main_phone,main_email) values ("97744572","serverus@gmail.com");

insert into instructor (name,salary,user_id,contact_id) values ("Albus",12000,3,3);
insert into instructor (name,salary,user_id,contact_id) values ("serverus",43000,4,4);

insert into course (name,fee,instructor_id,department_id) values ("java",23500,1,2);
insert into course (name,fee,instructor_id,department_id) values ("sql",43500,1,1);
insert into course (name,fee,instructor_id,department_id) values ("python",21100,2,2);

select i.id,i.name as 'instructor name ',count(c.id) as 'number of courses'
from instructor i join course c  on i.id=c.instructor_id
group by i.id;

insert into department (name) values ("product manager");
insert into department (name) values ("programming");


select d.name as 'instructor',avg(i.salary) as 'avg salary' 
from instructor i  
join course c on i.id=c.instructor_id 
join department d on d.id=c.department_id
group by d.name;

insert into learner_course (learner_id,course_id,date_of_enroll) values (2,4,'2026-11-20');
insert into learner_course (learner_id,course_id,date_of_enroll) values (2,6,'2026-10-12');
insert into learner_course (learner_id,course_id,date_of_enroll) values (2,5,'2026-01-02');

select c.name as course,count(lc.learner_id) as 'total enrolled'
from learner_course lc join course c
on c.id=lc.course_id 
group by c.name;

