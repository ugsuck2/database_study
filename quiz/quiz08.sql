-- 문제 9

select 
	empno "EMPNO",
	ename "ENAME",
	to_char((sal * 12)+comm,'fm999,999,999') "SALARY"
from emp
where ename = 'ALLEN'

-- 문제 10

select 
	empno "EMPNO",
	ename "ENAME",
	hiredate "HIREDATE",
	'$'||to_char((sal * 12)+comm,'fm999,999,999') "SAL",
	'$'||to_char(((sal * 12)+comm)*1.15,'fm999,999,999') "15%인상"
from emp
where comm is not null


select comm from emp
