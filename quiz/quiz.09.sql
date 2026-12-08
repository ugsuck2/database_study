
-- 문제 1

select 
	profno,
	name,
	pay,
	bonus,
	case 
		when bonus>0 then pay*12+bonus
		else pay*12
	end total
from professor
where deptno = 201


-- 문제 2

select 
	empno,
	ename,
	comm,
	case 
		when comm is not null then 'Exist'
		else 'NULL'
	end NVL2
from emp
where deptno = 30;
