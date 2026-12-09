
/*------------------------------------------------------------------------*/

join   조인
->  join 기준 -> 해당 기준을 연결하여 여러 테이블 데이터를 합쳐서 조회

select * from emp;   -- deptno  부서번호
select * from dept; -- 부서정보테이블 deptno 컬럼 식별자

select 
	*
from emp E,dept D
where E.deptno = D.deptno;


select 
	E.empno,E.ename,E.sal,E.deptno,D.dname,D.loc
from emp E,dept D
where E.deptno = D.deptno;


select 
	E.empno,E.ename,E.sal,E.deptno,D.dname,D.loc
from emp E inner join dept D
on E.deptno = D.deptno;


-- emp dept 조인  + 부서번호가 20,30 만 조회


select 
	E.empno,E.ename,E.sal,E.deptno,D.dname,D.loc
from emp E,dept D
where E.deptno = D.deptno
and e.deptno in (20,30) ;

select 
	E.empno,E.ename,E.sal,E.deptno,D.dname,D.loc
from emp E inner join dept D
on E.deptno = D.deptno
where e.deptno in (20,30)



-------------------------------------------------

select *
from emp e, dept d  --> 카티션 곱



-------------------------------------------------

select * from student;
select * from professor;

select * 
from student s, professor p
where s.profno = p.profno;


select s.name 학생명, p.name 교수명, s.studno 학번, p.profno
from student s inner join professor p
on s.profno = p.profno;


/*-----------------------------------------------------------*/
inner join  vs   outer join

select count(*)
from student s, professor p
where s.profno = p.profno;


select count(*) from student;
select count(*) from professor;

select * from student

---------
inner join -> 조인 기준에 따라서 합침 (profno 같은가?) -> profno null 이면 합침불가  -> 제외
(* inner join 시 null 은 제외 )


outer join  -> 합치는 기준이 null 인 데이터(행)도 그대로 보존해서 합침



select * 
-- from student s left outer join professor p
-- from professor p right outer join student s
from student s right outer join professor p
on s.profno = p.profno


-- join 결과 개수

--inner join
select count(*)
from student s, professor p
where s.profno = p.profno;   --15  20명중 5개가 null

-- outer
select *
from professor p left outer join student s -- 22개 학생 20명 교수 16명
on s.profno = p.profno
order by p.profno;

--원래 교수는 16명이지만 지도학생 없는 (null) 보존 하면서 join조건에 맞춰서 교수데이터 복제되면서 join



-- 지도학생이 없는 교수의 수
select count(*)
--select *
from professor p left outer join student s
on s.profno = p.profno
where s.studno is null
--order by p.profno

-------------------------------
full outer join : 양쪽 모두 유지하는 형태

select *
from professor p full outer join student s
on s.profno = p.profno
order by p.name






