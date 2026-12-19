# Write your MySQL query statement below


-- Method 1: Using Union ALL
with table_1 as (
select employee_id from employees where employee_id not in (select employee_id from salaries)
union
select employee_id from salaries where employee_id not in (select employee_id from employees))
select * from table_1 order by employee_id;
