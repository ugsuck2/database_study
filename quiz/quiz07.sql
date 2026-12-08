-- 문제 7

select 
	studno "STUDNO",
	name "NAME",
	birthday "BIRTHDAY"
from student
where to_char(birthday,'mm') = '01'


-- 문제 8
select 
	empno "EMPNO",
	ename "ENAME",
	to_char(hiredate,'yy/mm/dd') "HIREDATE"
from emp
where to_char(hiredate,'mm') in ('01','02','03')
	





	
	