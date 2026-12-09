select
	avg(sal)
from emp;

select avg(sal)
from emp
where deptno = 30;

select
	deptno, avg(sal)
from emp
group by deptno;

select 
	deptno 부서,count(*) 인원, avg(sal) 평균급여
from emp
group by deptno;

select
	job 직업, avg(sal) 평균급여
from emp
group by job;


select 
	job 직업, max(sal) "1등급여"
from emp
group by job;

select 
	deptno 부서, max(sal) "1등급여"
from emp
group by deptno;