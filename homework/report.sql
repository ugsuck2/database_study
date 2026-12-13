
-- 문제 1.
select 
	d.dname 학과명,
	(
		select count(*)
		from student s
		where s.deptno1 = d.deptno
	) 학생수,
	(
		select round(avg(height),1)
		from student s
		where s.deptno1 = d.deptno
	) 평균키
from department d
where (
		select count(*)
		from student s
		where s.deptno1 = d.deptno
	) >=2
order by 학생수 desc, 학과명;


-- 문제 2.
select
	s.name 학생명,
	d.dname 학과명,
	s.weight 몸무게,
	(
		select round(avg(sub.weight),1)
		from student sub
		where s.deptno1 = sub.deptno1
	) 학과평균몸무게
from student s, department d
where s.weight < (
						select avg(sub.weight)
						from student sub
						where s.deptno1 = sub.deptno1
					)
and s.deptno1 = d.deptno
order by s.weight, s.name;



-- 문제 3.
select
	d.dname 부서명,
	count(*) 직원수,
	round(avg(e.pay)) 평균연봉
from dept2 d, emp2 e
where d.dcode = e.deptno
group by d.dname
order by 평균연봉 desc;

-- 문제 4.
select 직원명, 직급, 연봉
from (
	select
		name 직원명,
		position 직급,
		pay 연봉,
		dense_rank() over(partition by position order by pay desc) 순위
	from emp2
	where position is not null
)
where 순위 = 2
order by 연봉 desc;
select * from emp2;


-- 문제  5.

select 
	교수명,
	d.dname 학과명,
	지도학생수,
	round(b.평균,1) 학과평균지도학생수
from (
		select p.profno, p.name 교수명, p.deptno, count(s.studno) 지도학생수
		from professor p left outer join student s
		on s.profno = p.profno
		group by p.profno, p.name, p.deptno
	) a, 
	(
		select deptno, avg(지도학생수) 평균
		from (
				select p.profno, p.deptno, count(s.studno) 지도학생수
				from professor p left outer join student s
				on s.profno = p.profno
				group by p.profno, p.deptno
			) x
		group by deptno
	) b,
	department d
where d.deptno = b.deptno
and a.deptno = d.deptno
and a.지도학생수 > b.평균
order by a.지도학생수 desc, a.교수명;



-- 문제 6

select
	s.name 학생명,
	d.dname 학과명,
	sc.total 총점,
	(
		select round(avg(sc2.total),1)
		from score sc2, student s2
		where sc2.studno = s2.studno
		and s2.deptno1 = s.deptno1
	) 학과평균총점
from student s, department d, score sc
where s.deptno1 = d.deptno
and s.studno = sc.studno
and sc.total >=(
					select avg(sc2.total)
					from score sc2, student s2
					where sc2.studno = s2.studno
					and s2.deptno1 = s.deptno1
				)
order by sc.total  desc, s.name;
								

-- 문제 7.
select 
	e.name 직원명,
	d.dname 부서명,
	d.area 근무지역,
	e.pay 연봉
from emp2 e, dept2 d
where d.area = (
				select area from dept2
				where dcode in (
								select deptno from emp2
								where name = 'AL Pacino'
				)
)
and e.deptno = d.dcode
and e.pay > (
				select pay from emp2
				where name = 'AL Pacino'
)
order by e.pay desc;
	

-- 문제 8.

select
	d.dname 학과명,
	max(sc.total) 최고점,
	min(sc.total) 최저점,
	max(sc.total) - min(sc.total) 점수차이
from student s, score sc, department d
where s.studno = sc.studno
and s.deptno1 = d.deptno
group by d.dname
having max(sc.total) - min(sc.total) > (
		select (max(total) - min(total)) / 2.0
		from score
	)
order by 점수차이 desc;


-- 문제 9.

select
	e.position 직급,
	count(*) 전체직원수,
	(
		select count(*)
		from emp2 e2
		where e2.position = e.position
		and e2.pay > (
							select avg(e3.pay)
							from emp2 e3
							where e3.deptno = e2.deptno
		)
	) 평균초과직원수,
	round(
	(
		select count(*)
		from emp2 e2
		where e2.position = e.position 
		and e2.pay > (
							select avg(e3.pay)
							from emp2 e3
							where e3.deptno = e2.deptno
		)
	)
	* 100.0 / count(*), 1 ) 비율
from emp2 e
where e.position is not null
group by e.position
order by 비율 desc, 직급;


-- 문제 10.

select 
	d.dname 학과명,
	a.name 학생명,
	a.height 키,
	a.학과내순위
from (
		select 
			name,
			height,
			deptno1,
			row_number() over(partition by deptno1 order by height desc,name) 학과내순위
		from student
) a, department d
where a.deptno1 = d.deptno
and a.학과내순위 <=2
order by d.dname, a.학과내순위;

select * from student;
select * from department;



