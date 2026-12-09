1)

select 
	name, 
	jumin,
	to_char(birthday,'yy/mm/dd'),
	to_char(birthday,'q') ||'분기' 분기
from student


2)

select 
	empno,
	ename,
	sal,
	case 
		when sal<=1000 then 'Level 1'
		when sal<=2000 then 'Level 2'
		when sal<=3000 then 'Level 3'
		when sal<=4000 then 'Level 4'
		else 'Level 5'
	end 급여등급
from emp;
		
