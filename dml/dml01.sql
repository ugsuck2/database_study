-----------------------------------------------
dml  테이블 내부의 데이터 조작

데이터(행단위) -> 컬럼값

저장  	insert
수정		update
삭제 	delete
병합 	merge

insert into 테이블명  (컬럼명,컬럼명,....)
values (데이터값,데이터값,...)

--전체 컬럼에 데이터 저장 + 컬럼 순서에 맞춰서 저장 -> 컬럼명 생략 가능
--컬럼 개수가 맞지 않으면 -> 컬럼 순서대로 앞에서부터 저장, 나머지는 기본값 (null)
insert into 테이블명
values (데이터값, 데이터값,...)


select * from new_table1;

insert into new_table1 (no,name,birth)
values(1,'name1',current_date);  -- 타입값이 안맞으면 저장 불가

insert into new_table1 (no,name,birth)
values(2,'name2',current_date);

insert into new_table1 (name,no,birth)  -- 순서 바꿔도 값  맞으면 됨
values('name3',3,current_date);

insert into new_table1 (no,name,birth)
values(4,'name4','2020-02-25'); --to_date(), ::date 날짜자동타입변환

insert into new_table1 					--  values에 데이터값 순서대로 다 넣으면 생략가능
values(5,'name5',current_date);

insert into new_table1
values(6,'name6');      -- 생략시 값이 null로 들어감


-- 여러 데이터를 한번에 저장
insert into new_table1
values
	(7,'name7',null),
	(8,'name8',current_date),
	(9,'name9','2021-12-31');


-------------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회 -> 데이터 복사

select * from new_table1;   --5개 컬럼 존재  3개컬럼 복사, 나머지 2개는 기본값(default)
select * from new_table2;

insert into new_table2 (no,name,birth)
select no,name,birth from new_table1
where no < 5;


insert into new_table2 (no,name,birth)
select 10,'name10',current_date;


----------------------------------------------------
데이터 수정 update

update 테이블명
set 컬럼명 = 값,
	컬럼명 = 값,
	컬럼명 = 값
where 조건;

-- dept2 복사 -> dept3 저장
select * from dept3;
	
Seoul Branch Office -> Incheon Branch Office

update dept3
set area = 'Incheon Branch Office'  -- update 하기전에 select 로 확인하는걸 추천
where area = 'Seoul Branch Office'

Sales1 Team  -> Sales First Team

update dept3
set dname = 'Sales First Team'
where dcode = '1008'
--where dname = 'Sales1 Team';

-- delete update 처리 -> 타겟을 명확하게 지정하고 진행 -> 식별자|기본키|pk 역할 컬럼을 기준으로 처리
-- 조건을 누락하면 전체 데이터가 다 적용됨 주의!!!

-- 테이블 복사 
create table professor2
as 
select * from professor;

select * from professor2;
> bonus 를 받는 교수들의 bonus금액을  +100 (100원 인상)

update professor2
set bonus = bonus + 100
where bonus is not null;

교수번호가 1001인 사람 bonus 10만원 더 인상

select * from professor2
where profno = 1001

update professor2
set bonus = bonus + 10
where profno = 1001;

---------------------------------------------
TCL
Transaction

begin			트랜잭션 시작
commit			확정
rollback		취소(되돌리기)

begin -> commit
begin -> rollback

select * from new_table2;

1) begin;
insert into new_table2 (no,name,birth) values (11,'name11',current_date);
--insert
--insert
--update
select * from new_table2;

rollback;


2) commit;
begin;
insert into new_table2 (no,name,birth) values (12,'name12',current_date);
--insert
--insert
--update
select * from new_table2;
commit;
select * from new_table2;



3) ddl 테이블 생성/수정/삭제

begin;
drop table new_table2; 		--drop table rollback -> Postgresql 제공
rollback;
select * from new_table2;


/*---------------------------------------------------------*/
데이터 삭제
delete

delete from 테이블명
where 조건;

select * from dept3;

--select *   셀렉트 먼저 해보기!!
delete from dept3
where dcode = '0001';

begin:

--select *   셀렉트 먼저 해보기!!
delete from dept3
where dcode = '0001';
--rollback;
--commit;

--삭제
truncate vs delete
delete  	: dml where조건 적용 후 삭제가능 특정행만 삭제   상대적으로 느림
truncate 	: ddl 전체포멧삭제			  전체초기화      빠름
*트랜잭션 적용시 rollback 가능(오라클 db의 경우 truncate 적용시 바로 적용)




