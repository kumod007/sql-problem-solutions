# Write your MySQL query statement below


-- Solution 1: Using Self Join
-- select m.name from employee as e
-- join employee as m on e.managerid=m.id
-- group by m.id,m.name having count(distinct e.id)>=5;



select name from employee
where id in (select managerid from employee group by managerid having count(*)>=5);
