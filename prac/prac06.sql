1)

create table r_user
(
	user_no integer,
	user_name varchar(16) default 'guest',
	join_date date default current_date,
	user_level integer default 1
);

insert into r_user values
	(1,'kim','2024-01-01',3);
insert into r_user values
	(2);
insert into r_user values
	(3,null);

select * from r_user order by user_no;


2)

create table r_item
(
	item_code varchar(6) unique,
	item_name varchar(32) not null,
	price integer
);

insert into r_item values
	('A001','연필',500);
insert into r_item values
	('A001', '지우개', 300); -- item_code는 속성이 unique 여서 중복된 값이 올수 없다.
insert into r_item values
	('A002', null, 400);	-- item_name은 속성이 not null이기 때문에 null인 값이 올 수 없다.
insert into r_item values
	(null, '자', 1000);		-- unique는 NULL을 허용한다
insert into r_item values
	(null, '공책', 2000);    -- NULL은 서로 같은 값으로 보지 않아서 여러 개 가능

select * from r_item order by item_name;


3)

create table r_score
(
	student_no integer,
	name varchar(16) not null,
	score numeric(3) constraint r_score_check check (score between 0 and 100),
	grade varchar(1) constraint r_grade_check check (grade in ('A', 'B', 'C', 'D', 'F'))
);

insert into r_score values (1, 'kim', 95, 'A');
insert into r_score values (2, 'lee', 105, 'A'); --score between 제약 위배
insert into r_score values (3, 'park', 70, 'E'); -- grade in 제약 위배
insert into r_score values (4, 'choi', null, 'B'); --not null 없으므로 가능
insert into r_score values (5, 'jung', 0, 'F'); 

select * from r_score order by student_no;












