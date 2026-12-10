select 
	s.name 학생명,
	p.name 교수명,
	d.dname 학과명
from student s, professor p, department d
where s.profno = p.profno 
and s.deptno1 = d.deptno
and s.deptno1 = 102;


select 
	s.name 학생명,
	d1.dname 전공학과,
	p.name 교수명,
	d2.dname 교수소속학과
from student s, professor p, department d1, department d2
where s.profno = p.profno
and s.deptno1 = d1.deptno
and p.deptno = d2.deptno
and s.deptno1 != p.deptno;


select
	sd.name 이름, 
	sc.total 점수,
	h.grade 학점
from student sd, score sc, hakjum h
where sd.studno = sc.studno
and sc.total between h.min_point and h.max_point
and h.grade = 'B+'
order by sc.total desc;


select
	p.name 교수명
from professor p left outer join student s
on p.profno = s.profno
where s.studno is null
order by p.name


select
	e1.ename 사원명,
	e2.ename 상사명
from emp e1 left outer join emp e2
on e1.mgr = e2.empno
order by e1.empno;



select
	e1.empno 사원번호,
	e1.ename 이름,
	e1.hiredate 입사일,
	count(e2.empno) 늦은사람수
from emp e1 left outer join emp e2
on e2.hiredate>e1.hiredate
group by e1.empno, e1.ename, e1.hiredate
order by 4, e1.empno;


select
	ename 이름,
	sal 급여
from emp
where sal > (
				select avg(sal)
				from emp			
)
order by sal desc;


select
	name 이름,
	deptno 부서번호
from emp2
where deptno in (
				select dcode
				from dept2
				where area = 'Seoul Branch Office'
)
order by name;


select
	name 이름,
	height 키
from student
where height > all(
					select height
					from student
					where grade = 1
)
order by height;


select
	name 이름,
	grade 학년,
	height 키
from student
where (grade,height) in (
				select grade,max(height)
				from student
				group by grade
)
order by grade;

select
	name 교수명
from professor p
where exists (
						select profno
						from student s
						where p.profno = s.profno
)
order by name


select
	ename 이름,
	sal 급여,
	deptno 부서번호
from emp a
where sal > (
				select avg(sal)
				from emp b
				where a.deptno = b.deptno
)
order by deptno, sal desc;







