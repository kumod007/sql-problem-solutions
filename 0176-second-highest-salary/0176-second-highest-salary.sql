# Write your MySQL query statement below

-- Method 1: Using Sub-Query
-- select * from (
-- select * from (
-- select salary as SecondHighestSalary from employee
-- where salary<(select max(salary) from employee)
-- order by salary desc limit 1) as table_1
-- union all
-- select null as SecondHighestSalary) as table_2 limit 1;


-- Method 2: Using Windows Function
-- with table_1 as (
-- select *,
-- dense_rank() over(order by salary desc) as ranking
-- from employee)

-- select * from (
--     select distinct salary as SecondHighestSalary from table_1 where ranking=2
--     union
--     select null) as table_2 limit 1 

-- Method 3: Using Select only
-- select (select distinct salary from employee order by salary desc limit 1 offset 1) SecondHighestSalary;


-- Method 4: Using Max Logic
select max(salary) as SecondHighestSalary  from employee
where salary <(select max(salary) from employee);