
-- 서브쿼리 2

행 번호 : row_number() over()
행번호 : row_number() over(order by 기준)


select 
	row_number() over(),
	studno,
	name
from student
--where row_number<5 from에서 where로 거르기 때문에 row_number을 못쓴다.

select *
from(
		select 
			row_number() over(),
			studno,
			name
		from student
)
where row_number < 5;

----------
limit  -- 몇개만 자른다.


select 
	row_number() over(),
	studno,
	name
from student
limit 5;


select 
	row_number() over(order by height) row_number,
	studno,
	name,
	height
from student
limit 5;

------offset


select 
	row_number() over(order by height) row_number,
	studno,
	name,
	height
from student
limit 5 offset 10;   -- offset : 건너뛰기 페이징

-- 페이징 공식    limit 한페이지에 보여줄 개수 offset( 페이지번호 -1 ) * 한페이지에 보여줄 개수


-- 학생들 -> 3명씩 한팀 팀별로 조회

select * 
from (
	select 
		row_number() over() row_number,
		ceil(row_number() over()) / 3.0 team,
		studno,
		name,
		height
	from student
)
where team = 3

/*-------------------------------------------*/
group by 집계 + subquery

부서별로 최대 급여

select                   --ename, sal 집계기준도 아니고   집계결과+일반컴럼은 같이 조회 안됨
	ename,
	sal,
	deptno,
	max(sal)
from emp
group by deptno, ename				-- 목적에 맞는 그룹화가 아님


select deptno, max(sal)   ->max_sal
from emp
group by deptno


select A.ename, A.sal, A.deptno, B.max_sal
from emp A,
	(select deptno, max(sal) max_sal
	from emp
	group by deptno) B
where A.deptno = B.deptno
order by deptno;


select A.ename, A.sal, A.deptno, ( select max(sal)
									from emp B
									where B.deptno = A.deptno) max_sal_as 
from emp A;


부서번호, 부서이름, 부서별최대급여

select
	e.deptno 부서번호,
	d.dname 부서이름,
	( select max(sal)
		from emp B
		where B.deptno = e.deptno) max_sal
from emp e, dept d
where e.deptno = d.deptno
group by e.deptno, d.dname
order by e.deptno;


-- subquery
select deptno, Max(sal) max_sal, (select dname from dept where deptno = e.deptno)
from emp e
group by deptno


select deptno, dname, Max(sal)
from(
	select e.deptno, d.dname, e.sal
	from emp e, dept d
	where e.deptno = d.deptno
)
group by deptno, dname;

