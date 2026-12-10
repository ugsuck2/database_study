/*-----------------------------------------------*/
서브 쿼리(Sub-Query)

select 	(쿼리 : 스칼라 서브쿼리 )
from	(쿼리 : 인라인 뷰 )
where	(쿼리 : 서브쿼리 )
;

select * from emp;

-- 20번 부서사람들만 조회

select * from emp
where deptno = 20;

-- 사원이 7844인 사원과 같은 부서사람들 조회

select deptno from emp
where empno = 7844

select * from emp
where deptno = (	select deptno 
					from emp
					where empno = 7844
					);

-------------------------------------------------------------
select * from emp2;
select * from dept2;

--포항 사무실에서 일하는 직원 목록 조회

--join
select *
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = 'Pohang Main Office';

-- 서브쿼리

select *
from emp2
where deptno in (
	select dcode
	from dept2
	where area = 'Pohang Main Office'
);

-- 포항 사무실에서 일하는 직원목록 조회 + 0001번 부서 제외


select *
from emp2
where deptno in (
	select dcode
	from dept2
	where area = 'Pohang Main Office' 
	and deptno != '0001'
);


select *
from emp2
where deptno in (
	select dcode
	from dept2
	where area = 'Pohang Main Office' 
	and dcode != '0001'
);

-------------------------------------------------------------



select *
from emp2
where deptno in (
	select dcode
	from dept2
	where area = 'Pohang Main Office' 
	and dcode = deptno
);


select *
from emp2 
where exists (
	select dcode
	from dept2
	where area = 'Pohang Main Office' 
	and dcode = deptno
);


select *
from emp2 e2
where exists (
	select dcode
	from dept2
	where area = 'Pohang Main Office' 
	and dcode = e2.deptno
);


--------------------------------------------
student

select * from student;

-- 학번 9513 학생의 키보다 작은 학생들 조회

select *
from student
where height < (
	select height
	from student
	where studno = 9513
)


-- 2학년중 제일 최고 몸무게보다 더 무거운 학생

select *
from student
where weight > (	
	select max(weight)
	from student
	where grade = 2)

--------------------------------------------
any
all


--학년별 가장 큰 몸무게
select max(weight) from student
group by grade;

select *
from student
where weight < all (select max(weight) from student
				group by grade);

비교군 < any (58,81,83,82)    < 83
비교군 < all (58,81,83,82)	 < 58
비교군 > any (58,81,83,82)	 > 58
비교군 > all (58,81,83,82)	 > 83



-- 내부에 존재하는가 exists
-- 단일행 비교   = < in    
-- 다중행 비교  in, not in , > any all
-- 다중 컬럼 비교 (컬럼수에 맞춰서) = in ...

-------------------------------------------------
각 학년별로 가장 큰 몸무게를 가진 학생들 조회

select *
from student
where weight in ( select max(weight)
				from student
				group by grade); --논리에 오류가 있다 -> 다중컬럼비교를 쓴다.
				


select *
from student
where (grade,weight) in ( select grade,max(weight)
				from student
				group by grade);

---------------------------------------------------------
emp2 기준 전체 평균 급여보다 많이 받는 직원들 조회

select avg(pay)
from emp2;

select * from emp2
where pay > (select avg(pay)
			from emp2);

-------------------------------------------------------------
emp2 특정 사람의 포지션의 평균급여
'Al pacino'

select avg(pay)
from emp2
where empno = 19960101;

select round(avg(pay))
from emp2
where position = (
	select position
	from emp2
	where empno= 19960101
);

-- emp2 기준 , 각자 자기 자신의 직급(position)의 평균 급여보다 많이 받는 직원


select t
where 	pay >		select round(avg(pay))
					from emp2
					where position = 각자 자신의 포지션


select *
from emp2 e
where pay  > (	select round(avg(pay))
				from emp2 e2
				where e2.position = e.position)
				-- where position = 각자 자신의 포지션;


-- emp2 기준 자신과 같은 고용형태(emp_type)의 평균 급여보다 적게 받는 직원 목록 조회

select *
from emp2 A
where pay < (
				select avg(pay)
				from emp2 B
				where B.emp_type = A.emp_type
);







