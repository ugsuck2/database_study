
select 
	e.empno 사번,
	e.name 이름,
	e.deptno 부서번호,
	d.dname 부서이름,
	d.area 근무지역,
	e.pay 급여
from emp2 e, dept2 d
where d.area in (
					select area from dept2
					where dcode = (
									select deptno from emp2
									where name = 'AL Pacino'
					)
)
and e.deptno = d.dcode
and e.pay > (
				select avg(e2.pay)
				from emp2 e2, dept2 d2
				where e2.deptno = d2.dcode
				and d2.area in (
									select area from dept2
									where dcode = (
													select deptno from emp2
													where name = 'AL Pacino'
									)
								)
			)


select * from dept2;
select * from emp2
