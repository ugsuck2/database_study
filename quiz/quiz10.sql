-- 문제 1
select
	deptno,
	name,
	case 
		when name = 'Audie Murphy' then 'BEST!'
		else null
	end DECODE
from professor
where deptno = 101
union all
select 
	deptno,
	name,
	null
from professor
where deptno != 101


-- 문제 2

select
	deptno,
	name,
	case 
		when name = 'Audie Murphy' then 'BEST!'
		else 'GOOD!'
	end 비고
from professor
where deptno = 101
union all
select 
	deptno,
	name,
	null
from professor
where deptno != 101


-- 문제 3


select
	deptno,
	name,
	case 
		when name = 'Audie Murphy' then 'BEST!'
		else 'GOOD!'
	end 비고
from professor
where deptno = 101
union all
select 
	deptno,
	name,
	'N/A'
from professor
where deptno != 101



-- 문제 4

select 
	name,
	jumin,
	case 
		when substr(jumin,7,1) = '1' then '남자'
		when substr(jumin,7,1) = '2' then '여자'
	end 성별
from student
where deptno1 = 101


-- 문제 5

select 
	name,
	tel,
	case split_part(tel,')',1)
		when '02'  then '서울'
		when '031' then '경기'
		when '051' then '부산'
		when '053' then '대구'
		when '055' then '경남'
		else '기타'
	end 지역
from student
where deptno1 = 101;
		
		