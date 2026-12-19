# Write your MySQL query statement below

-- Method 1: Using Left Join
select u.unique_id,e.name from employees as e left join employeeuni as u on e.id=u.id;
