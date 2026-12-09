select
	empno 사번,
	name 이름, 
	to_char(birthday,'yy/mm/dd') 생년월일,
	hobby 취미, 
	pay*1.5 성과급,
	split_part(emp_type,' ',1)||'  family' 직원분류,
	tel,
	case
		when pay >=35000001 and pay <= 45000000 then '하'
		when pay >=45000001 and pay <= 60000000 then '중'
		when pay >=60000001 then '상'
		else '화이팅'
	end 급여수준
from emp2
where extract(year from birthday) between 1970 and 1979 
	and (tel like '02)%' or tel like '031)%');




select 
	deptno 부서번호, avg(sal) 평균급여
from emp
group by deptno
having avg(sal)>= 2000
;


select
	p_date 판매일자, sum(p_qty) 판매수량, sum(p_total) 판매금액
from panmae
group by p_date
order by p_date


select
	p_date 판매일자, 
	p_code 상품코드,
	sum(p_qty) 판매수량,
	sum(p_total) 판매금액
from panmae
group by rollup(p_date, p_code)
order by p_date, p_code;
































