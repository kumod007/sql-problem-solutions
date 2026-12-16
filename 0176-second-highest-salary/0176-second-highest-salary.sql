# Write your MySQL query statement below

select * from (
select * from (
select salary as SecondHighestSalary from employee
where salary<(select max(salary) from employee)
order by salary desc limit 1) as table_1
union all
select null as SecondHighestSalary) as table_2 limit 1;


-- with table_1 as (
-- select *,
-- dense_rank() over(order by salary desc) as ranking
-- from employee)

-- select * from (
--     select distinct salary as SecondHighestSalary from table_1 where ranking=2
--     union
--     select null) as table_2 limit 1