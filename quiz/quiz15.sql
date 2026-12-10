--1

select 
	s.name "stu_name",
	s.deptno1,
	d.dname "dept_name"
from student s, department d
where s.deptno1 = d.deptno
order by s.deptno1


--2

select
	e.name,
	e.position,
	e.pay,
	p.s_pay "LOW PAY",
	p.e_pay "HIGH PAY"
from emp2 e left outer join p_grade p
on e.position = p.position
where e.position is not null;
	

--3

select
	e.name,
	extract(year from'2010-05-30'::date) - extract(year from e.birthday) + 1  한국나이,
	e.position 지금포지션,
	p.position 그나이에맞는포지션
from emp2 e left outer join p_grade p
on extract(year from'2010-05-30'::date) - extract(year from e.birthday) + 1 
	between p.s_age and p.e_age
order by 2;


--4

select 
	c.gname,
	c.point,
	g.gname "gname_1"
from customer c, gift g
where 
	c.point>= g.g_start
	and g.gname = 'Notebook';

select * from customer;
select * from gift;
	


--5

select 
	p1.profno,
	p1.name,
	to_char(p1.hiredate ,'yy/mm/dd') "hiredate",
	count(p2.profno)
from professor p1 left outer join professor p2
on p2.hiredate < p1.hiredate
group by p1.profno, p1.name, p1.hiredate
order by 4;



-- 6

select 
	e1.empno,
	e1.ename,
	e1.hiredate,
	count(e2.empno)
from emp e1 left outer join emp e2
on e2.hiredate < e1.hiredate
group by e1.empno, e1.ename, e1.hiredate
order by 4;























