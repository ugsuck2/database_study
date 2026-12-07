select name 이름,
	SUBSTR(TO_CHAR(birthday, 'YYYY'), 3) 년도,
	extract('month' from birthday) 월,
	extract('day' from birthday) 일
	from student;


select 
	name, tel, 
	strpos(tel,')') 괄호위치
from student
where deptno1 = 201


select 
	name,
	tel,
	strpos(tel,'3') 첫3위치
from student
where deptno1 = 101


select
	name,
	tel,
	split_part(tel,')',1) 지역번호
from student
where deptno1 = 201

