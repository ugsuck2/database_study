
-- 1

select * from score;
select * from hakjum;

select sd.studno 학번, sd.name 이름, sc.total 점수, h.grade 학점
from student sd, score sc, hakjum h
where sd.studno = sc.studno and
sc.total between h.min_point and h.max_point
order by sc.total desc; 


--2

select sd.studno 학번, sd.name 이름, sc.total 점수, h.grade 학점
from student sd, score sc, hakjum h
where sd.studno = sc.studno and
sc.total between h.min_point and h.max_point
and sd.deptno1 in (101,102)
order by sc.total desc; 


--3

select * from student;
select * from department;

select sd.name, sd.grade, p.name "name_1", p.deptno, d.dname
from student sd, professor p, department d
where sd.profno = p.profno and
p.deptno = d.deptno and
p.deptno != 301