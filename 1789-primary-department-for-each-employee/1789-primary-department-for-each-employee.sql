# Write your MySQL query statement below

-- Method 1: Using Subquery + Union All
-- with table_1 as (
--     select * from employee where primary_flag="Y")
--     select employee_id,department_id from employee where employee_id not in (select employee_id from table_1)
--     union all
--     select employee_id,department_id from table_1;



-- Method 2: Using Group By 
select employee_id,department_id from employee 
where primary_flag="Y" or 
employee_id in (select employee_id from employee group by employee_id having count(*)=1)