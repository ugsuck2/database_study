------------------------------------------------------
복수행 (다중행) 함수      (집계처리)

count(대상)  갯수세기

select * from emp;


select count(*) from emp;

count (대상)  대상에 따라서 갯수가 계산 (null 제외)
			* 전체, 기본키(PRimary key)  - 중복x유니크값 , null 이 아닌 존재값

select 
	count(ename),
	count(empno),
	count(mgr),
	count(comm),
from emp;

select
	count(*)
from emp
where comm is null;

select 
	count(grade)
from student
where grade = 4;


-------------------------------

수치 집계
sum /  avg / max / min / stddev / variance

select 
	empno, ename
	--count(*) 오류난다. 행 개수가 안맞아서.   
from emp;

집계함수들 끼리는 괜찮다.


-- 총 직원수, 전체 급여 합계, 전체 성과금(comm)
select 
	count(*), sum(sal) 전체급여, sum(comm)
from emp;


-- 10,20부서에 다니는 사람들만, 총 직원수, 전체급여 합계

select
	count(*) 총직원수 ,sum(sal) "전체 급여 합계", '1020부서'
from emp
where deptno in (10,20)


select
	count(height),
	count(studno),
	sum(height),
	avg(height),
	max(height),
	min(height),
	stddev(height), -- 표준편차
	variance(height),	-- 분산
	avg(weight)
from student;

/*-----------------------------------------*/

그룹화 group by

select ...
from ...
where ...
group by 컬럼대상을 지정( 지정된 컬름으로 그룹지어서 계산 )	
		*  group by 에 지정한 컬럼 select 조회로 사용가능

having

order by ...

---학생들 학년별 평균키
select '1학년',avg(height)
from student
where grade = 1
union all
select '2학년', avg(height)
from student
where grade = 2
union all
select '3학년',avg(height)
from student
where grade = 3
union all
select '4학년',avg(height)
from student
where grade = 4;

select grade, avg(height)
from student
group by grade
order by grade;

select grade, avg(height), count(*), avg(weight)
from student
group by grade
order by grade;


select 
	studno,count(*)
from student
group by studno;  -- 다 다른값 -> count 다 1 뜸


-- 1,2,3 학년만 학년별 평균키   학년 기준 내림차순 정렬


select grade , avg(height)
from student
where grade in (1,2,3)
group by grade
--order by grade desc;
order by 1 desc;  -- 어지간하면 숫자보단 컬럼으로 정렬하는게 낫다



emp
1) 급여가 2000이상인 직원들 대상, 부서별 평균급여
2) 부서별 평균급여가 2000이상인 부서의 부서별 평균급여

select 
	deptno, avg(sal)
	from emp
where sal>=2000
group by deptno;

2) 
select
	deptno, avg(sal)
from emp
-- where avg(sal) >= 2000   group by 및 집계함수 결과는 where 에서 비교 불가능
group by deptno
having avg(sal) >= 2000;  -- group by 집계 결과 -> 조건  having 절에서 가능


student 
학생 학년별 평균 몸무게
평균몸무가게 65키로 이상만

select
	grade, avg(weight)
from student
group by grade
having avg(weight) >= 65;

student 
4학년을 제외하고 
학생 학년별 평균 몸무게
평균몸무게가 65키로 이상만
학년별 오름차순 정렬

select 
	grade, avg(weight)
from student
where grade in (1,2,3)
group by grade
having avg(weight)>=65
order by grade;


select 
	deptno, avg(sal)
from emp
group by deptno;

select
	job, avg(sal)
from emp
group by job;

select
	deptno, job, avg(sal)
from emp
group by deptno, job
order by job, deptno desc;






