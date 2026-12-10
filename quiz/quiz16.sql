select * from panmae;
select * from product; 
select * from gift*

select 
	pa.p_date 판매일자,
	pr.p_code 상품코드,
	pr.p_name 상품명,
	pr.p_price 상품가,
	pa.p_qty 구매수량,
	to_char(p_total,'fm99,999,999') 총금액,
	p_total*100 적립포인트,
	case when substr(pa.p_date,5,4) = '0101'
	     then pa.p_total*200
	     else pa.p_total*100
	end 새해2배적립포인트,
	g.gname 사은품명,
	g.g_start "포인트start",
	g.g_end"포인트END"
from panmae pa
join product pr on pa.p_code = pr.p_code
left outer join gift g
on (case when substr(pa.p_date,5,4) = '0101'
	     then pa.p_total*200
	     else pa.p_total*100
	end) between g.g_start and g.g_end
order by pa.p_date, pr.p_code;





-- 선생님 풀이
-- 새해2배적립포인트를 기준으로 해당 포인트 기준으로 받을수 있는 사은품을 보여준다
-- 위 조건때문에 outer join 이 아닌 inner join을 써야한다.
select * from panmae;
select * from product;
select * from gift;

select
	--TO_DATE(pm.p_date, 'YYYYMMDD')
	TO_CHAR(pm.p_date::date, 'YYYY-MM-DD') 판매일자,
	pm.p_code 상품코드,
	pd.p_name 상품명,
	TO_CHAR(pd.p_price, 'FM999,999') 상품가,
	pm.p_qty 구매수량,
	TO_CHAR(pm.p_total, 'FM999,999') 총금액,
	pm.p_total * 100 적립포인트,
	CASE
		WHEN RIGHT(pm.p_date, 4) = '0101' THEN pm.p_total * 200  
		ELSE pm.p_total * 100
	END "적립2배이벤트",
	gf.gname 사은품명,
	gf.g_start 포인트START,
	gf.g_end 포인트END
from panmae pm, product pd, gift gf
where pm.p_code = pd.p_code
AND (CASE
		WHEN RIGHT(pm.p_date, 4) = '0101' THEN pm.p_total * 200  
		ELSE pm.p_total * 100
	END) BETWEEN gf.g_start AND gf.g_end
order by pm.p_date;