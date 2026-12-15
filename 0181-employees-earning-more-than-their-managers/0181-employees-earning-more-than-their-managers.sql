# Write your MySQL query statement below

-- Solution 1: Self Join 
-- select a.name as employee from employee as a
-- join employee as b on a.managerid=b.id
-- where a.salary>b.salary;

-- Solution 2: Correlated Subquery
-- select a.name as employee from employee as a
-- where a.salary > (select b.salary from employee as b where a.managerid=b.id);

-- Solution 3: Using exists
select a.name as employee from employee as a
where exists (select 1 from employee as b where a.managerid=b.id and a.salary>b.salary);