create database lms;
use lms;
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

insert into users (username,password,role) values ("varsha","varsha@123","learner");
insert into contact (main_phone,main_email) values ("4362567","varsha@gmail.com");
insert into address (city) values ("tirchy");
insert into learner (name,user_id,contact_id,address_id) values ("varsha",5,5,3);

insert into learner_course (learner_id,course_id,date_of_enroll) values (4,9,now());
insert into learner_course (learner_id,course_id,date_of_enroll) values (4,7,now());

select c.name as course,count(lc.learner_id) as 'total enrolled'
from learner_course lc join course c
on c.id=lc.course_id 
group by c.name;

select c.name as course ,count(l.id) as learner 
from course c join learner_course lc on c.id=lc.course_id
join learner l on l.id=lc.learner_id
group by c.id,c.name
having learner>=1
order by learner asc
limit 2;

alter table instructor
add column lead_id int null, add constraint fk_instructor_lead
foreign key (lead_id) 
references instructor (id);

update instructor set lead_id = 1 where id =1 ;

select i.name as Instructor, coalesce(l.name, "No Lead") as 'Lead_name'
from instructor i  
LEFT JOIN instructor l 
ON l.id = i.lead_id;

select l.name, count(i.id) as 'Number_of_Instrcutors'
from instructor i 
JOIN instructor l ON l.id = i.lead_id
group by l.id, l.name;

select i.name from instructor i
where exists (select i.name from instructor i join course c on i.id=c.instructor_id);

-- display department tht has atleast one instructor 
select d.name
from department d 
where EXISTS (select 1 from department d 
JOIN course c ON d.id = c.department_id 
JOIN instructor i ON i.id = c.instructor_id);

DELIMITER $$
create procedure login(
IN p_username varchar(255) , 
IN p_password varchar(255), 
OUT p_role varchar(255) )

BEGIN
	DECLARE v_password varchar(255);
    DECLARE v_role varchar(255);
    DECLARE v_isactive boolean;
    
	
    select u.password, u.role, u.is_active into v_password, v_role, v_isactive
    from users u
    where u.username=p_username;
    
    -- check for validate
    IF v_password IS NULL OR p_password <> v_password THEN  
		SIGNAL sqlstate "45000" SET message_text="Invalid credentials"; 
	END IF;
    IF v_isactive = FALSE THEN
		SIGNAL sqlstate "45000" SET message_text="User is disabled";
	END IF;
    SET p_role = v_role; 
END;
$$

CALL login('harsha', 'harsha@123', @role); -- LEARNER
select @role;

CALL login('albus', 'albus@123', @role); -- INSTRUCTOR
select @role;

CALL login('dfsdgsdfsdf', 'albus@123', @role); -- Error Code: 1644. Invalid credentials

CALL login('albus', 'albus123', @role); -- Error Code: 1644. Invalid credentials

CALL login('rathika', 'rathika@123', @role); -- Error Code: 1644. User is disabled

select * from user; 
delete from user where id=10;
update user SET is_active=false where id=9;
update user SET is_active=true where id between 1 and 11 ; 


-- Signup 
DELIMITER $$
create procedure learner_signup(
IN p_username varchar(255),
IN p_password varchar(255), 
IN p_main_phone varchar(255),
IN p_main_email varchar(255),
IN p_learner_name varchar(255)
)

begin
	declare v_user_id INT; 
    declare v_contact_id INT; 
    if EXISTS ( select 1 from users u where u.username = p_username) THEN
		SIGNAL sqlstate '45000' SET message_text='Username already taken, try a new one'; 
    end if; 
    
    insert into user(username,password, role, is_active) values (p_username, p_password, 'LEARNER', true); 
    SET v_user_id = last_insert_id(); 
    
    insert into contact(main_phone, main_email) values (p_main_phone, p_main_email);
    SET v_contact_id = last_insert_id(); 
    
    insert into learner(name,user_id,contact_id) values (p_learner_name, v_user_id, v_contact_id);
end;
$$
 
CALL learner_signup('rathika', 'rathika@123', '556445889', 'rathika@gmail.com', 'rathika');
 
CALL learner_signup('rathika', 'rathika@123', '556445889', 'rathika@gmail.com', 'rathika');
-- Error Code: 1644. Username already taken, try a new one

-- enroll
DELIMITER $$
create procedure enroll(
IN p_learner_id INT,
IN p_course_id INT,
IN p_amount_paid double,
IN p_coupon varchar(255))
BEGIN
declare v_discount double;
declare v_fee double;

-- validate learner_id
IF NOT EXISTS (select 1 from learner where id=p_learner_id) THEN
	SIGNAL SQLSTATE '45000' SET message_text = 'Leearner id invalid';
END IF; 

-- validate course_id
IF NOT EXISTS (select 1 from course where id=p_course_id) THEN
	SIGNAL SQLSTATE '45000' SET message_text = 'Course id invalid';
END IF; 

-- validate if already enrolled 
IF EXISTS (select 1 from learner_course where learner_id = p_learner_id AND course_id = p_course_id) THEN
	SIGNAL SQLSTATE '45000' set message_text = 'Learner already enrolled in the course'; 
END IF; 

-- compute discount given 
select fee into v_fee
from course 
where id = p_course_id; 

SET v_discount = v_fee - p_amount_paid; 

-- insert for enroll 
insert into learner_course(learner_id, course_id, date_of_enroll, amount_paid, coupon, discount)
values 
(p_learner_id, p_course_id, current_date(), p_amount_paid, p_coupon, v_discount); 
END;
$$

CALL enroll(11, 1, 3200, 'DISCOUNT300'); 
CALL enroll(11, 1, 3200, 'DISCOUNT300'); 

CALL enroll(110, 1, 3200, 'DISCOUNT300'); 
CALL enroll(11, 100, 3200, 'DISCOUNT300');


-- horizontal view
create view learner_view AS
select l.id as 'learner_id', l.name as 'learner_name', u.username as 'username', u.is_active , 
c.main_phone as 'contact' , c.main_email as 'email' , coalesce(a.city, "Not given") as 'City' 
from learner l 
LEFT JOIN users u ON l.user_id = u.id 
LEFT JOIN contact c ON l.contact_id = c.id 
LEFT JOIN address a ON l.address_id = a.id; 

select * from learner_view; 

-- vertical view
create view active_learner_view AS
select l.id as 'learner_id', l.name as 'learner_name', u.username as 'username', u.is_active , 
c.main_phone as 'contact' , c.main_email as 'email' , coalesce(a.city, "Not given") as 'City' 
from learner l 
LEFT JOIN users u ON l.user_id = u.id 
LEFT JOIN contact c ON l.contact_id = c.id 
LEFT JOIN address a ON l.address_id = a.id
where u.is_active=true;

select * from active_learner_view;

-- create a view of stats for courses having learners  
create view course_learner_stats AS
select c.name as 'course name', i.name as 'instructor name', count(l.id) as 'number_of_learners'
from learner l 
JOIN learner_course lc ON l.id = lc.learner_id
JOIN course c ON lc.course_id = c.id
JOIN instructor i ON i.id = c.instructor_id
group by c.id,c.name, i.name;

select * from course_learner_stats; 
