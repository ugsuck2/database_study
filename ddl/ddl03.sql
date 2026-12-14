---------------------------------------------------------
ddl 제약조건 key

pk(primary key) 기본키 (테이블당 한개만 설정 가능)
fk(foreign key) 외래키 (다른 테이블 식별 참조)

create table t4
(
	no numeric(3) primary key, -- 기본키 설정(not null, unique 포함)
	name varchar(8),
	birth date
);

select * from t4;

insert into t4 values(1,'name1',current_date);

insert into t4 values(1,'name2',current_date); -- pk 중복 불가

insert into t4 values(null,'name1',current_date); -- pk null 불가

-------------------- 기본키 한개만 설정

create table t5
(
	no numeric(3) primary key, -- 기본키 설정(not null, unique 포함)
	id varchar(32) primary key, -- pk 두개 설정하는 표기  xxx
	name varchar(8),
	birth date
);

create table t5
(
	no numeric(3), 
	id varchar(32), 
	name varchar(8),
	birth date, 
	constraint t5_pk primary key (no,id) -- no,id 두개 컬럼을 묶어서 pk로 설정	
);

insert into t5
values(1,'1','name1',current_date);

insert into t5
values(1,'2','name1',current_date);

insert into t5
values(2,'1','name1',current_date);

insert into t5
values(2,'2','name1',current_date);

select * from t5;












