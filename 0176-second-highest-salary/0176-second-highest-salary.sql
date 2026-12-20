# Write your MySQL query statement below

-- Method 1: Using Subquery
-- select max(salary) as SecondHighestSalary from employee 
-- where salary<(select max(salary) from employee);


-- Method 2: Using Windows Function
-- select(select salary from (
--     select *,dense_rank() over(order by salary desc) as ranking from employee) as table_1
-- where ranking=2 limit 1) as SecondHighestSalary;

-- Method 3: Using Distinct + Offset
-- select(select distinct salary from employee order by salary desc
--          limit 1 offset 1) as SecondHighestSalary;


-- Method 4: Using Correlated Query
select(select distinct salary  from employee as s1
where (select count(distinct salary) from employee as s2 where s2.salary>s1.salary)=1) as SecondHighestSalary;