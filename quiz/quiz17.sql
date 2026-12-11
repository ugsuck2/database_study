--1

select s.name, s.deptno1, d.dname
from student s inner join department d
on s.deptno1 = d.deptno
where s.deptno1 = (	
					select deptno1
					from student
					where name =  'Anthony Hopkins');


--2 
select 
	p.name,
	p.hiredate,
	d.dname
from professor p, department d
where p.deptno =  d.deptno
and p.hiredate > (
					select hiredate
					from professor
					where name = 'Meg Ryan'
) 
order by p.hiredate;

--3

select 
	s.name,
	s.weight
from student s
where s.weight > (
					select avg(weight)
					from student
					where deptno1 = 201)



--4

select 
	e.empno,
	e.name,
	d.dcode deptno
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = 'Pohang Main Office';



select * from dept2;
select * from emp2;



select 
	e.empno,
	e.name,
	e.deptno
from emp2 e
where e.deptno in (
					select dcode
					from dept2
					where area = 'Pohang Main Office'
);