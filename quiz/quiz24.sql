create table T_MENU_12
(
	menu_id numeric(10) primary key,
	menu_name varchar(128) not null,
	price numeric(10),
	category varchar(64),
	dev_date date
);

insert into T_MENU_12
values
	(1,'싸이버거',6000,'완전식품',current_date),
	(2,'콩나물비빔밥',7000,'탄수화물',current_date),
	(3,'닭가슴살',3000,'단백질',current_date),
	(4,'베트남쌀국수',8000,'탄수화물',current_date),
	(5,'라면',2000,'밀가루',current_date);

select * from T_MENU_12;

update T_MENU_12
set price = 8500
where menu_id = 4;

delete from T_MENU_12
where menu_name = '라면';

select * from T_MENU_12;