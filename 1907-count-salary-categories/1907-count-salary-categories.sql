# Write your MySQL query statement below

-- Method 1: Using CTE + UNION ALL
-- with table_1 as (
-- select
--     sum(case when income<20000 then 1 else 0 end) as "LowSalary",
--     sum(case when income between 20000 and 50000 then 1 else 0 end) as "AverageSalary",
--     sum(case when income>50000 then 1 else 0 end) as "HighSalary" 
-- from accounts)

-- select "Low Salary" as category,LowSalary as accounts_count from table_1
-- union all
-- select "Average Salary" as category,AverageSalary as accounts_count from table_1
-- union all
-- select "High Salary" as category,HighSalary as accounts_count from table_1


-- Method 2: Direst Union ALL
select "Low Salary" as category, sum(income<20000) as accounts_count from accounts
union all
select "Average Salary" as category, sum(income between 20000 and 50000) as accounts_count  from accounts
union all
select "High Salary" as category, sum(income>50000) as accounts_count  from accounts
