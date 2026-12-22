# Write your MySQL query statement below


-- Method 1: using Windows Function
with table_1 as (select *,id - row_number() over(order by id) as diff from stadium where people>=100)
select id,visit_date,people from table_1 
where diff in (select diff from table_1 group by diff having count(*)>=3)



-- Method 2: Using Joins
