select
	ename, sal
from emp
where job = 'MANAGER';

select 
	*
from emp
where deptno = 30 and sal >= 1500;

select
	name, height
from student
where height between 170 and 180

select 
	ename,job
from emp
where job in ('CLERK','ANALYST');


select 
	ename
from emp
where ename like '_A%';

select 
	ename, comm
from emp
where comm is not null;

select 
	ename, hiredate
from emp
where hiredate > '1981-06-01';


select 
	ename, sal
from emp
where deptno = 20
order by sal desc;


select 
	name, grade, height
from student
order by grade, height desc;


select
	ename, comm
from emp
order by comm desc nulls last;

select
	name, grade
from student
where grade =1
union
select
	name, grade
from student
where grade = 4;

select
	ename
from emp
except
select
	ename
from emp
where comm is not null;

select 
	studno 식별번호,name 이름,deptno1 학과
from student
where deptno1 = 102
union all
select
	profno 식별번호,name,deptno
from professor
where deptno = 102
order by 이름

select 
	name 이름, 
	split_part(email,'@',1) 메일아이디
from professor;

select 
	name,
	replace(tel,')','-') 전화번호
from student
where deptno1 = 101;


select
	name,
	left(jumin,6) 생년월일
from student

select
	lpad(ename,8,'*') 마스킹이름
from emp;


select 
	ename 이름,
	round(sal,-2) 반올림급여
from emp;

select 
	empno 사원번호,
	ename 이름
from emp
where mod(empno,2) = 1;


select 
	ename 이름,
	extract(year from hiredate) 입사연도
from emp
where extract(year from hiredate) = 1981;

select 
	ename 이름,
	hiredate 입사일,
	(hiredate + interval '6 months')::date 수습종료일
from emp
where deptno = 10;

