
--1
select 
	e.name,
	e.position,
	e.pay
from emp2 e
where pay > (
				select min(pay)
				from emp2
				where position = 'Section head'				
)
order by pay desc;


--2

select 
	s.name,
	s.grade,
	s.weight
from student s
where s.weight < (
					select min(weight)
					from student
					where grade = 2
);


--3

select 
	d.dname,
	e.name,
	e.pay
from dept2 d, emp2 e
where e.deptno = d.dcode
and pay < all (
				select avg(pay)
				from emp2
				group by deptno
);













