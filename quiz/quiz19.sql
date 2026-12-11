
--1
select
	p.profno,
	p.name,
	d.dname
from professor p, department d
where p.deptno = d.deptno
and (p.deptno,p.hiredate) in (
					select deptno,min(hiredate)
					from professor
					group by deptno
)
order by p.hiredate;


--2

select 
	e.name,
	e.position,
	e.pay
from emp2 e
where (e.position,e.pay) in (
				select position,max(pay)
				from emp2
				group by position
)
order by e.pay;


