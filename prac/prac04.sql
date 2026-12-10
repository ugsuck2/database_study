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
and sc.total >= 85;




