-- 조인 join 2

select * from student;
select * from professor;
select * from department;

select s.name, s.deptno1 , d.dname, d.build
from student s,department d
where s.deptno1 = d.deptno

select p.name,p.deptno, d.dname, d.build
from professor p, department d
where p.deptno = d.deptno

-- 학생, 학생의 지도교수, 학생의 학과정보
select s.studno, s.name, p.profno, p.name, d.dname
from student s, professor p, department d
where s.profno=p.profno	
	and s.deptno1 = d.deptno



select s.studno, s.name, p.profno, p.name, d.dname
from student s inner join professor p
	on s.profno=p.profno	
		inner join department d
			on s.deptno1 = d.deptno


-- 101번 학과만 다니는 학생

select s.studno, s.name, p.profno, p.name, d.dname
from student s, professor p, department d
where s.profno=p.profno	
	and s.deptno1 = d.deptno
	and s.deptno1 = 101;

	