# Write your MySQL query statement below

with table_1 as (
select *,
dense_rank() over(order by salary desc) as ranking
from employee)

select * from (
    select distinct salary as SecondHighestSalary from table_1 where ranking=2
    union
    select null) as table_2 limit 1