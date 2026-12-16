# Write your MySQL query statement below


-- Method 1: using Windows Function
-- with table_1 as (
-- select *,id - row_number() over(order by id) as pos from stadium where people>=100)

-- select id,visit_date,people from table_1 
-- where pos in (select pos from table_1 group by pos having count(*)>=3) order by id,visit_date;



-- Method 2: Using Joins

with table_1 as (
select s1.id as id1,s2.id as id2,s3.id as id3
from stadium as s1
join stadium as s2 on s2.id-s1.id=1 and s2.people>=100
join stadium as s3 on s3.id-s1.id=2 and s3.people>=100
where s1.people>=100),

    table_2 as (
        select id1 from table_1
        union
        select id2 from table_1
        union
        select id3 from table_1)
    
    select s.* from table_2 as t
    join stadium as s on t.id1=s.id order by s.visit_date;