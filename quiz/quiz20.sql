
--1
select
	d.dname,
	(	
		select max(height)
		from student
		where deptno1 = s.deptno1 
	) max_height,
	s.name,
	s.height
from student s, department d
where s.deptno1 = d.deptno
and s.height = (select max(height)
                from student
                where deptno1 = s.deptno1)
order by s.name desc
;

--2

select 
	s.grade,
	s.name,
	s.height,
	(
		select round(avg(height),1)
		from student
		where grade = s.grade
	) avg_height
from student s
where s.height > (
		select avg(height)
		from student
		where grade = s.grade
	)
order by grade



