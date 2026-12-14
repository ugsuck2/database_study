CREATE TABLE temp_professor
AS
SELECT * FROM professor;

select * from temp_professor;

update temp_professor
set bonus = 200
where position = 'assistant professor';

select * from temp_professor
where position = 'assistant professor';

update temp_professor
set pay = pay*1.15
where position in (
					select t.position
					from temp_professor t
					where name =  'Sharon Stone'
);

