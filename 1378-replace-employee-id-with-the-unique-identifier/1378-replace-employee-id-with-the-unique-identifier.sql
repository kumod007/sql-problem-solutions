# Write your MySQL query statement below

-- Method 1: Using Left Join
-- select u.unique_id,e.name from employees as e left join employeeuni as u on e.id=u.id;


-- Method 2: Using Correlated Query
select (select u.unique_id from employeeuni as u where u.id=e.id)  as unique_id,
e.name from employees as e

