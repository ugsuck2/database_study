/*--------------------------------------------*/
기타 복수행 함수


내역 집계 (소계)


-- emp 부서와 직업별 평균 급여와 사원수

select 
	deptno, job, avg(sal), count(*)
from emp
group by deptno, job;

-- emp 부서별 평균 급여와 사원수
select 
	deptno, avg(sal), count(*)
from emp
group by deptno;

-- emp 전체 평균 급여와 사원수

select
	deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by deptno, job
union all
select 
	deptno, job, avg(sal), count(*)
from emp
group by deptno, job
union all
select 
	deptno, null, avg(sal), count(*)
from emp
group by deptno
union all
select
	null,null,avg(sal), count(*)
from emp
--order by 1,2;
order by deptno,job;


------------

group by rollup
1) group by deptno, job 집계
2) group by deptno 집계
3) 전체집계

select 
	deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by rollup(deptno,job)
order by 1,2;


group by rollup(job,deptno,empno)
group by job, deptno, empno
group by job, deptno
group by job



select 
	deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by rollup((deptno,job))
order by 1,2;


-----------------------------------------
--CUBE
select 
	deptno, job, avg(sal) 평균급여, count(*) 사원수
from emp
group by cube(deptno,job)
order by 1,2;

---
rollup
1) deptno, job
2) deptno
3) ()

cube
1) deptno, job
2) deptno
3) 	     , job
4) ()

/************************************************************/

순위 rank() over() (order by 정렬기준)
그룹단위 그룹내 순위 rank() over() (partition by 그룹기준 order by 정렬기준)

dense_rank()

select 
	ename,
	sal
from emp
order by sal desc;


select 
	ename,
	sal,
	rank() over(order by sal) 급여낮은순위,
	rank() over(order by sal desc) 급여높은순위,
	dense_rank() over(order by sal desc) 급여높은순위
from emp;

select 
	name,
	height,
	rank() over(order by height desc),
	dense_rank() over(order by height desc),
	height,
	grade,
	rank() over(partition by grade order by height desc)
from student
order by grade;




















		