

----------------------------------
조건 where 절
필터링 기능.
select ...
from ...
where ...

select * from emp

select * from emp where empno = 7369;

select *  -- 전체 컬럼 조회
from emp	-- emp테이블에서
where sal > 2500; 		-- sal값이 2500보다 큰 경우

select ename   -- 이름을 조회
from emp
where sal > 2500;

select * from emp
where job = 'SALESMAN'

-- 부서번호가 10번인 사원들의 정보를 조회해라

select *
from emp
where deptno = 10;

-- 부서번호가 10번이 아닌 사원들의 정보
-- 10번 부서 아닌 다른부서 사람들 정보

select *
from emp
where deptno != 10;
-- where deptno <> 10;

-- and or
select *
from student
where weight >= 55;
			-- 몸무게가 55kg이상

--55~75kg
select *
from student
where weight >= 55 And weight <=70;
-- where weight Between 55 And 70;

-- student 1~3학년만 조회

select *
from student
where grade Between 1 And 3;

select *
from student
where grade >=1 and grade <=3;

select *
from student
--where grade != 4;
where grade in (1,2,3);

-- Not
-- 2학년 4학년만 조회
select *
from student
where grade in (2,4);
-- where grade = 2 or grade = 4
-- where grade != 1 And grade <> 3
-- where grade Not in (1,3)

-- 패턴 검색
like 패턴검색(문자)
	% : O~n개 아무갯수나
	_ : 해당위치에 한개


select * 
from emp
--where ename = 'SMITH';
--where ename LIKE '%M%'   --  123M123  M123  123M
--where ename LIKE '%M'  : M으로 끝나는 ename
where ename like '__M%'  -- : 세번째 글자가 M


-- null : 데이터가 없다. 비어있다.

 select * from emp;

 select *
 from emp
 -- where comm = null 안됨
 where comm is null -- 반대는  is not null


-- 날짜 비교

미래일수록 큰값
과거일수록 작은값

select * from emp
where hiredate = '1981-02-20'  -- '81/02/20'

select * from emp
--where hiredate <= '1981-04-05';
where hiredate > '1981-04-05';

/************************/
정렬
기본조회는 정렬(순서)이 보장되지 않는다
order by
order by 정렬기준컬럼  [ASC(오름차순) | DESC(내림차순)]

select ...
from ...
where ...
order by ... -- 이 순서로 작성

select * 
from student
order by name desc; -- 입력 안하면 오름차순 정렬 (기본값)


-- 학년 내림차순 정렬 -> 이름과 학년만 조회
select name, grade
from student
order by grade desc;

-- 1,2,3 학년 학생들만, 이름, 학년 키 정보만 조회. 키 내림차순으로 조회

select name, grade, height
from student
where grade in (1,2,3)
order by height desc;

select name, grade, height
from student
order by height, grade desc;

select name, grade, height
from student
order by grade desc, height;

select * from student
order by birthday desc;
--date 날짜도 정렬    오름차룬 작은값 -> 큰값  : 과거 -> 미래, 날짜 내림차순 미레->과거


-- null 정렬
select * from emp
order by comm nulls first; -- nulls first 오름차순에서 null이 뒤로 가지만 앞으로 뺀다.
						    -- nulls last : null을 마지막으로
select * from emp
where comm is not null
order by comm desc;
					



































