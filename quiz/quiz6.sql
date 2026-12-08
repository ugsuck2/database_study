--문제 3

select 
	ename "ENAME",
	replace(ename,(substr(ename,3,2)),'--') "REPLACE"
from emp
where deptno = 20;


-- 문제 4

select 
	name "NAME",
	replace(jumin,substr(jumin,7,7),'-/-/-/-') 주민뒷자리숨김
from student
where deptno1 = 101;


-- 문제 5

select 
	name "NAME",
	tel "TEL",
	replace(tel,
	split_part(split_part(tel,')',2),'-',1),
	repeat('*',length(split_part(split_part(tel,')',2),'-',1)))) "REPLACE"
from student
where deptno1 = 102;

-- 문제 6
select 
	name "NAME",
	tel "TEL",
	replace(tel,split_part(tel,'-',2),'****')
from student
where deptno1 = 101

