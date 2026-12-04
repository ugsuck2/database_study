Read 조회하기 -> Select
SELECT 조회대상(컬럼명) from 테이블명;
조회대상 전체컬럼 ALL

테이블 구조 확인
pgAdmin -> 테이블정보 -> Properties -> Column

select *
from information_schema.columns
where table_name = 'emp';

select * from dept;

select * from fruit;
select * from professor;
select * from 과목;
select * from 학생;
select * from 수강;

select * from emp;

select job from emp;


select 
	ename,
	job,
	hiredate
from emp;

--컬럼의 별명 지정

select 
	컬럼명,
	컬럼명 AS '컬럼별칭'
	컬럼명 '컬럼별칭',
	컬럼명 컬럼별칭
from 테이블명;

select 
	empno as "사원번호",
	ename "사원이름",
	job 직업,
	hiredate "고용일자"
from emp;

----------------------------------------------------------
조회시 리터럴 값 활용
 
select empno,ename from emp;

select 123,'문자열' from dept;
select 123,'문자열' from emp;
select * from dept;

select 123 number, '문자열' string from dept;


--from 없이 그냥 단독으로 select 가능
select 123,'문자열'

select '문자문자' as "문자별칭"

----------------------------------------------------------------------
--문자 이어붙이기
||

select '문자'||'이어붙이기'||'완료';
select * from dept;

select deptno,dname from dept;

select deptno||dname from dept;


select 
	'부서번호'|| deptno as "부서번호",
	'부서이름'|| dname 부서이름
from dept


-- concat 함수

select concat('부서번호',deptno) deptno , concat('부서이름',dname,'입니다~') dname
from dept;


select 123 number, '문자열' string from dept;

--------------------------------------------------------------------------------
--distinct 중복제거
select * from emp;
select job from emp;

select distinct job from emp;

select distinct(job) from emp;

select distinct job, deptno from emp; -- 두 제목을 묶어서 거르므로 job이름이 같더라도 deptno값이 다르기때문에 출력


select name || 'ID :' || ID || 'weight : '|| weight  "ID AND WEIGHT" from student;

select ename|| '(' || job || ')' || ' , ' || ename || '`' || job || '`' "NAME AND JOB" from emp;

select ename || '`s sal is $' || sal  "Name and Sal" from emp;























