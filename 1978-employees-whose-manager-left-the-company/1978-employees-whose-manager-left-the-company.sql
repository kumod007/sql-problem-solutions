# Write your MySQL query statement below

-- Method 1: Using Where Logic
-- select employee_id from employees 
-- where salary<"30000" and manager_id not in (select employee_id from employees)
-- order by employee_id;


-- Method 2: Using
select e1.employee_id from employees as e1
left join employees as e2 on e1.manager_id=e2.employee_id
where e1.salary<30000 and e2.employee_id is null and e1.manager_id is not null
order by e1.employee_id;
