단일행함수 (일반함수)

null 값을 처리
조건에 따라서 처리

coalesce -> 대상이 NULL 일때 기본값
coalesce(대상,기본값)
coalesce(대상1,대상2,대상3...) NULL이 아닌 첫번째 값


select 
	sal,
	comm,
	(sal*12) + comm 연봉,  -- null때문에 계산이 잘 안되는 경우 쓴다. 
	coalesce(comm, 12345),
	(sal*12) + coalesce(comm, 0) 연봉
from emp;


--comm O    sal*12 + comm
--comm X    sal*12

select
	sal,
	comm,
	sal*12 + comm
from emp
where comm is not null
union all
select
	sal,
	comm,
	sal*12
from emp
where comm is null;


select
	coalesce(null,10),
	coalesce(5,10),
	coalesce(null,10,20,30),
	coalesce(null,null,20,10);

** case 문   -- if else

case 대상
	when 비교값 then 결과1
	when 비교값 then 결과2
	when 비교값 then 결과3
	else 결과4 --생략가능 -> null
end

case
	when 조건 then 결과
	when 조건 then 결과
	else
end

select
	case 10
		when 1 then '1이다.'  -- 10 == 1
		when 5 then '5이다.'	  -- 10 == 5
		when 10 then '10이다.' -- 10 == 10
	else '모르겠다'
end;


select 
	deptno,
	case deptno
		when 10 then '10번부서'
		else '10번부서 아님'
	end
from emp;

-- 12 저학년
-- 34 고학년
select
	grade,
	case grade
		when 1 then '저학년'
		when 2 then '저학년'
		when 3 then '고학년'
		when 4 then '고학년'
	end 학년구분1,
	case 
		when grade in (1,2) then '저학년'
		when grade between 3 and 4 then '고학년'
		else '몇학년?'
	end
from student;


select 
	sal,
	comm,
	case
		when comm is null then sal*12
		when comm is not null then sal*12 + comm
	end 연봉
	-- case comm
	-- 	when null then sal*12,   -- comm = null -> 안되는 케이스
	-- 	else (sal*12 + comm)
	-- end 연봉

from emp;


select 
	sal,
	case
		when sal > 2000 then (
								case 
									when sal > 4000 then '엄청 많이 받네'
									else '2000보단 많이 받네'
								end
							)
		else '2000도 못받아?'
	end
from emp;


















