# Write your MySQL query statement below

-- Method 1: Using Subquery
select max(salary) as SecondHighestSalary from employee 
where salary<(select max(salary) from employee);