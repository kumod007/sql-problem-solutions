# Write your MySQL query statement below

-- Method 1: Using Self Join
-- select e.name as Employee from employee as e
-- join employee as m on e.managerid=m.id and e.salary>m.salary;



-- Method 2: Using Correlated Subquery
select e.name as Employee from employee as e
where e.salary>(select m.salary from employee as m where e.managerid=m.id)