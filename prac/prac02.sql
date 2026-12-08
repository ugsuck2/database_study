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
	'1,234,567'::numeric  + 1000  합계