select 
	e.ename 사원명,
	(select dname from dept d
	where e.deptno = d.deptno
	) 부서명
from emp e
order by empno;


select 
	e.ename 사원명,
	e.sal 급여,
	(
		select round(avg(e2.sal),2)
		from emp e2
		where e.deptno = e2.deptno
	) 부서평균
from emp e
order by e.empno;


select
	A.ename 사원명,
	A.sal 급여,
	B.avge 평균급여
from emp A ,(
				select round(avg(sal),2) avge, deptno
				from emp
				group by deptno
) B
where A.deptno = B.deptno
and A.sal>B.avge
order by A.deptno, A.sal desc; 


select
	A.ename 사원명,
	A.sal 급여,
	(
		select max(B.sal)
		from emp B
		where B.deptno = A.deptno
	) 부서최대,
	(
		select (max(c.sal)-A.sal)
		from emp C
		where C.deptno = A.deptno
	) 차이
from emp A
order by A.deptno, A.sal desc;


select
	row_number() over(order by s.height desc, studno)  번호,
	s.name,
	s.height
from student s
limit 5 offset 5;


select row_number 번호, team 팀, studno, name
from (
	select 
		row_number() over(order by studno) row_number,
		ceil(row_number() over(order by studno) / 4.0) team,
		studno,
		name,
		height
	from student
)
where team = 3
order by 번호;


create table book (
	book_no integer,
	title varchar(30),
	price integer,
	reg_date date default current_date,
	is_sale boolean default true
);


insert into book(book_no,title)
values(1,'SQL');

select * from book;



alter table book
add column stock integer default 0;

alter table book
rename title to book_title;

alter table book
alter column price type numeric(8,2);

select * from book;



insert into book(book_no,book_title,price)
values(2,'Python',25000);

insert into book(book_no,book_title,price)
values(3,'Java',30000);

insert into book(book_no,book_title,price)
values(4,'HTML',18000);

select * from book;


insert into book (book_no, book_title, price)
values
    (2, 'Python', 25000),
    (3, 'Java', 30000),
    (4, 'HTML', 18000);

select * from book order by book_no;



update book
set price = 20000
where price is null;

update book
set is_sale = false
where price = 30000;

select * from book order by book_no;




create table book_copy
as 
select * from book;

delete from book_copy
where is_sale = false;

select count(*) from book_copy;




begin;

delete from book_copy
where price = 25000;

select count(*) from book_copy;

rollback;

select count(*) from book_copy;

begin;

delete from book_copy
where price = 25000;

select count(*) from book_copy;

commit;

select count(*) from book_copy;
