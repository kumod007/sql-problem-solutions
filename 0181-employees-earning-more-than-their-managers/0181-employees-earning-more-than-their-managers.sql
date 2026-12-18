# Write your MySQL query statement below

-- Method 1:
select e.name as Employee from employee as e
join employee as m on e.managerid=m.id and e.salary>m.salary