# Write your MySQL query statement below

-- Method 1: Using Subquery
-- select max(salary) as SecondHighestSalary from employee 
-- where salary<(select max(salary) from employee);


-- Method 2: Using Windows Function
select(select salary from (
    select *,dense_rank() over(order by salary desc) as ranking from employee) as table_1
where ranking=2 limit 1) as SecondHighestSalary;