# Write your MySQL query statement below


-- Method 1: Using Self Join
-- select m.employee_id,m.name,count(e.employee_id) as reports_count,round(avg(e.age)) as average_age
-- from employees as e join employees as m on e.reports_to=m.employee_id
-- group by m.employee_id,m.name order by m.employee_id;


-- Method 2: Using correlated query

select e1.reports_to as employee_id,(select e3.name from employees as e3 where e3.employee_id=e1.reports_to) as name,
count(e1.employee_id) as reports_count,round(avg(e1.age)) as average_age
from employees as e1 where exists (select 1 from employees as e2 where e1.reports_to=e2.employee_id)
group by e1.reports_to order by e1.reports_to;