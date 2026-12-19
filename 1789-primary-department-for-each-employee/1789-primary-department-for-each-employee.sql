# Write your MySQL query statement below

with table_1 as (
    select * from employee where primary_flag="Y")

    select employee_id,department_id from employee where employee_id not in (select employee_id from table_1)
    union all
    select employee_id,department_id from table_1;