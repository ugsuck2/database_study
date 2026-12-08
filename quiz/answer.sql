1)
select 
	e.ename 사원명,
	e.sal 급여,
	d.dname 부서이름
from emp e
join dept d on e.deptno = d.deptno
where sal>2000;


2)
select 
	e.ename 사원명,
	e.sal 급여,
	s.grade 급여등급
from emp e
join salgrade s on e.sal between s.losal and s.hisal
order by e.sal desc;



3)
select 
	e.ename 사원명,
	e.hiredate 입사일,
	d.dname 부서이름
from emp e
join dept d on e.deptno = d.deptno
order by hiredate;



4)
select 
	e.ename 사원명,
	d.dname 부서이름,
	e.sal 급여,
	s.grade 급여등급
from emp e
join salgrade s on e.sal between s.losal and s.hisal
join dept d on e.deptno = d.deptno
where s.grade >= 3
order by e.sal desc;


select 
	e.ename 사원명,
	d.dname 부서이름,
	e.sal 급여,
	a.avg_sal 평균급여
from emp e
join dept d on e.deptno = d.deptno
join(
	select deptno, round(avg(sal),2) avg_sal
	from emp
	group by deptno
) a on e.deptno = a.deptno
where e.sal > a.avg_sal
order by d.dname, e.sal desc;





