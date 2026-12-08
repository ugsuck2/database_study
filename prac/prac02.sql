select 
	ename,
	To_char(hiredate,'yyyy년 mm월 dd일') 입사일자
from emp;

select 
	ename,
	to_char(sal*12,'fm999,999,999') 연봉
from emp
where deptno = 10;

select
	'20261225'::date - current_date 남은일수

select 
	to_number('1,234,567','9,999,999') + 1000 합계


select 
	ename, hiredate,
	case
		when extract('month' from hiredate
		) in ('10','11','12') then '4분기'
	end 입사분기
from emp
where extract('month' from hiredate
) in ('10','11','12')
		
