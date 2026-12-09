select
	count(*) 전체사원수,
	count(comm) 커미션사원수
from emp


select 
	round(avg(height),1) 평균키,
	max(height) 최대키,
	min(height) 최소키
from student

select
	grade,
	count(grade) 인원,
	round(avg(weight),1) 평균몸무게
from student
group by grade
order by grade;


select 
	deptno 부서,
	round(avg(sal),2) 평균급여
from emp
group by deptno
having avg(sal) >= 2000



select
	grade 학년,
	round(avg(height),1) 평균키
from student
where grade <> 4
group by grade
having avg(height)>=170
order by grade;










