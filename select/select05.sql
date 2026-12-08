타입변환

To_char 문자로			To_char(값, '형식')
To_date 날짜로			To_date(값, '형식')
To_number 숫자로			To_number(값, '형식')
::타입    postgresql 형변환 연산자   ::int    ::text   ::date   ::numeric
Cast(값 as 타입)   SQl 형변환


select 2+3;
select 2 + '4';    -- 자동형변환(암묵적/묵시적) : '4' 숫자로 바꿔서 계산
select 2 || '4';
select 2 + '4'::int; -- 명시적 형변환
select 2 + cast('4' as int) -- 명시적 형변환

select * from emp;
select sal + 500 from emp;
select * from student;
select jumin::numeric + 500 from student;   -- 그냥 더하기는 타입이 안맞음


select 
	12345,
	12345::text,
	current_date,
	to_char(current_date, 'yyyy' ),  --year month day;
	to_char(current_date, 'yy' ),
	to_char(current_date, 'mm' ),
	to_char(current_date, 'dd' ),
	to_char(current_date, 'yyyy년 mm월 dd일' ),
	to_char(current_date, 'day' ), -- 요일
	to_char(current_date, 'q' )  -- 분기

select 
	to_char(birthday,'yy') 년,
	to_char(birthday,'mm') 월,
	to_char(birthday,'dd') 일
from student;


select 
	to_char(current_date, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(current_timestamp, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh:mi:ss'),
	to_char(current_date, 'yyyy-mm-dd am hh:mi:ss')
;


select
	'12345'::int,
	to_number('12345','99999'),
	to_number('12345','999'),  --데이터손실
	'123456789'::int,
	'123455678892123'::numeric,  -- int는 정수형 숫자 -- numeric : 정수 + 소수
	5/2,
	5/2::numeric,
	to_number('12a345','99999'),
	to_number('12,345','99,999')
;

select 
	to_char(12345,'99999'),
	to_char(12345,'09999999999'),
	to_char(12345,'9999999.99'),
	to_char(12345,'9,999,999'),
	to_char(123456789,'fm999,999,999,999'),   -- fm은 앞쪽 공백 제거
	to_char(12345,'9,999,999')
;

-- to_date

select 
	'2015-11-23' || 3,
	'2015-11-23'::date + 3,
	'2015-11-23'::date + 5,
	'2015/11/23'::date + 5,
	'20151123'::date + 8,
	to_date('2015-11-23','yyyy-mm-dd'),
	to_date('25/03/04','yy/mm/dd'),
	to_date('2025,03,04','yyyy,mm,dd')
;

select 	
	'2026-03-23',
	substr('2026-03-23',6,2),
	to_date('2026-03-23','yyyy-mm-dd'),
	'2026-03-23'::date,
	to_char('2026-03-23'::date,'mm')  -- 월 추출
;

-- 이번달의 마지막날 조회
-- 다음달 1일 -> -1일
select
	current_date,
	current_date +interval '1 month',
	date_trunc('month' (current_date + interval '1 month')),
	(date_trunc('month', (CURRENT_DATE + interval '1 month') ))::date - 1 "이번달마지막날"
;
;

