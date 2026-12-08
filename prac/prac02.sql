
select
	 ename,
	 comm,
	 case 
 	 	when comm is null then sal*12
		else sal*12 + comm
	 end 연봉
from emp
where deptno = 30;

select
	ename,
	comm,
	(sal*12)+coalesce(comm,0) 연봉
from emp
where deptno = 30;


select
	name,
	coalesce(hpage,email,'정보없음') 연락처
from professor
where deptno = 102;

select
	ename,
	deptno,
	case deptno
		when 10 then '회계'
		when 20 then '연구'
		when 30 then '영업'	
	end 부서
from emp;


select
	name,
	height,
	case 
		when height >= 180 then '큰키'
		when height >= 170 then '보통'
		else '작은키'
	end 구분
from student;


select
	name,
	deptno2,
	case 
		when deptno2 is null then '없음'
		else '있음'
	end 부전공유무
from student;
		

select 
	ename,
	sal,
	case 
		when sal >= 3000 then 'A'
		when sal >= 2000 then 'B'
		when sal >= 1000 then 'C'
		else 'D'
	end 등급
from emp;
		

select
	deptno,
	name,
	position,
	case position
		when 'a full professor' then '정교수'
		when 'assistant professor' then '조교수'
		when 'instructor' then '강사'
		else '기타'
	end 직급한글
from professor
where deptno = 101

























