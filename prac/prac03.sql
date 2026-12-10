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

select
    deptno 부서,
    round(avg(sal),2) 평균급여,
    count(*) 사원수
from emp
group by rollup (deptno)
order by deptno;



select 
    deptno 부서,
    job 직업,
    count(*) 사원수
from emp
group by cube(deptno,job)
order by deptno, job;



select
    ename 이름,
    sal 급여,
    rank() over(order by sal desc) 순위
from emp
order by sal desc;


select
    grade 학년,
    name 이름,
    height 키,
    rank() over(partition by grade order by height desc) 학년내순위
from student
order by grade, height desc;


select 
    e.ename 사원이름,
    e.sal 급여,
    d.dname 부서이름,
    d.loc 부서위치
from emp E, dept D
where e.deptno = d.deptno and e.sal >2000
order by e.sal desc;


select
    p.name 교수명,
    s.name 학생명
from student s right outer join professor p
on s.profno = p.profno
order by p.name;