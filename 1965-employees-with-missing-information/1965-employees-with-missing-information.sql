# Write your MySQL query statement below


-- Method 1: Using Union ALL
-- with table_1 as (
-- select employee_id from employees where employee_id not in (select employee_id from salaries)
-- union
-- select employee_id from salaries where employee_id not in (select employee_id from employees))
-- select * from table_1 order by employee_id;


-- Method 2: Full Outer Join
-- (select e.employee_id from employees as e left join salaries as s on e.employee_id=s.employee_id where s.employee_id is null
-- union all
-- select s.employee_id from employees as e right join salaries as s on e.employee_id=s.employee_id where e.employee_id is null)
-- order by employee_id


-- Method 3: Union ALL + Group By
select * from 
(select employee_id from employees union all select employee_id from salaries) as table_1
group by employee_id having count(*)=1 order by employee_id;

