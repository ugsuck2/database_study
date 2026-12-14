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



4)

create table r_task
(
	task_no integer,
	title varchar(32) not null,
	done boolean default false
);

insert into r_task values (1, '청소', true);
insert into r_task values (2, '빨래', false);
insert into r_task values (3, '설거지');
insert into r_task values (4, '요리', true);

select * from r_task
where title in (
				select r.title from r_task r
				where r.done = true
);

select * from r_task
where title in (
				select r.title from r_task r
				where r.done != true
);

update r_task
set done = true
where task_no = 3;

select count(*) from r_task
where done = true;


5)

create table r_book
(
	book_no integer primary key,
	title varchar(32) not null,
	author varchar(16)
);

insert into r_book values (1, 'SQL', 'kim');
insert into r_book values (1, 'Java', 'lee'); -- 기본키는 중복된 값을 가질 수 없다. 추가 불가능
insert into r_book values (null, 'Python', 'park'); -- 기본키는 null도 안된다. 
insert into r_book values (2, 'HTML', null);
insert into r_book values (3, 'CSS', 'choi');

select * from r_book order by book_no;

6)

create table r_enroll
(
	student_no integer,
	course_code varchar(6),
	enroll_date date default current_date,
	constraint r_enroll_pk primary key (student_no,course_code)
);

insert into r_enroll (student_no, course_code) values (1,'C001');
insert into r_enroll (student_no, course_code) values (1,'C002');
insert into r_enroll (student_no, course_code) values (2,'C001');
insert into r_enroll (student_no, course_code) values (1,'C001');  -- 기본키가 (student_no,course_code)이기 때문에 다 똑같은 값은 기본키로 쓸수없다.
insert into r_enroll (student_no, course_code) values (null, 'C003'); --기본키의 쌍이기 때문에 null 안됨

select * from r_enroll;


7)

create table r_dept
(
	dept_no integer primary key,
	dept_name varchar(16)
);

create table r_emp
(
	emp_no integer primary key,
	emp_name varchar(16) not null,
	dept_no integer references r_dept(dept_no)
);

insert into r_dept values (10, '개발'), (20, '영업'), (30, '인사');

insert into r_emp values (1, 'kim', 10);
insert into r_emp values (2, 'lee', 20);
insert into r_emp values (3, 'park', 40);   -- r_dept에 40인 값이 없다
insert into r_emp values (4, 'choi', null);
insert into r_emp values (1, 'jung', 30); -- r_emp의 기본키인 emp_no에 같은 값을 넣어 위배

select e.emp_name, d.dept_name from r_emp e left outer join r_dept d
on e.dept_no = d.dept_no 
order by e.emp_no;


8)

create table r_club
(
	club_no integer primary key,
	club_name varchar(16)
);

create table r_member
(
	member_no integer primary key,
	member_name varchar(16),
	club_no integer references r_club(club_no) on delete set null
);

insert into r_club values (1, '독서'), (2, '등산'), (3, '낚시');
insert into r_member values (1, 'kim', 1), (2, 'lee', 2), (3, 'park', 2), (4, 'choi', 3);

select * from r_club where club_no = 2;

delete from r_club where club_no = 2;

select m.member_name,m.club_no,c.club_name 
from r_member m left outer join r_club c
on c.club_no = m.club_no
order by m.member_no;

select count(*) from r_club;


9)

create table r_customer
(	
	cust_no integer primary key,
	cust_name varchar(16)
);

create table r_order
(
	order_no integer primary key,
	cust_no integer references r_customer(cust_no) on delete cascade,
	amount integer
);

insert into r_customer values (1, 'kim'), (2, 'lee');
insert into r_order values (1, 1, 5000), (2, 1, 3000), (3, 2, 7000);

select * from r_order where cust_no = 1;

delete from r_order where cust_no = 1;

select * from r_order order by order_no;

drop table r_order_na;

create table r_order_na
(
	order_no integer primary key,
	cust_no integer references r_customer(cust_no),
	amount integer
);

insert into r_order_na values (1, 2, 100);

delete from r_customer where cust_no = 2; -- r_order_na 테이블에서 참조하기 때문에 삭제 불가.


10)

create table r_team
(
	team_no integer primary key,
	team_name varchar(16)
);

create table r_player
(
	player_no integer primary key,
	player_name varchar(16),
	team_no integer 
);

insert into r_team values (1, 'A팀'), (2, 'B팀');
insert into r_player values (1, 'kim', 1), (2, 'lee', 3);

alter table r_player
add constraint fk_player_team foreign key (team_no) references r_team(team_no) on delete set null;

--ERROR:  "r_player" 테이블에서 자료 추가, 갱신 작업이 "fk_player_team" 참조키(foreign key) 제약 조건을 위배했습니다
--(team_no)=(3) 키가 "r_team" 테이블에 없습니다. 

update r_player
set team_no = 2
where player_name = 'lee';

select constraint_name, constraint_type
from information_schema.table_constraints
where table_name = 'r_player';

alter table r_player
drop constraint fk_player_team;

insert into r_player values (3, 'park', 9);

select count(*) from r_player;



11)

create table r_log
(
	log_no integer primary key,
	msg varchar(32)
);

create sequence r_seq
increment by 10
start with 100;

select nextval('r_seq');

select currval('r_seq');

insert into r_log values(nextval('r_seq'),'a');
insert into r_log values(nextval('r_seq'),'b');
insert into r_log values(nextval('r_seq'),'c');

select * from r_log order by log_no;

select 'LOG' || nextval('r_seq');


12)

create table r_auto
(
	id integer generated always as identity primary key,
	name varchar(16)
);

insert into r_auto(name) values ('a');
insert into r_auto(name) values ('b');
insert into r_auto(name) values ('c');

insert into r_auto values (10,'d');
--오류:  "id" 칼럼에 non-DEFAULT 값을 입력할 수 없습니다
-- id를 순서대로 정하겠다고 generated always as identity로 선언 했기 때문에 다른 값을 쓸 수 없다.

select * from r_auto order by id;

create sequence r_cycle
increment by 1
start with 1
minvalue 1
maxvalue 3
cycle;

select nextval('r_cycle');

create sequence r_nocycle
increment by 1
start with 1
minvalue 1
maxvalue 3
no cycle;

select nextval('r_nocycle');
--ERROR:  nextval:  "r_nocycle" 시퀀스의 최대값(3)이 되었습니다 
-- no cycle을 값으로 줬기 때문에 반복하지 않는다.












