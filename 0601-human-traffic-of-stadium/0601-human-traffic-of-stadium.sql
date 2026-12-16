# Write your MySQL query statement below


-- Method 1: using Windows Function
with table_1 as (
select *,id - row_number() over(order by id) as pos from stadium where people>=100)

select id,visit_date,people from table_1 
where pos in (select pos from table_1 group by pos having count(*)>=3) order by id,visit_date;