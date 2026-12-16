# Write your MySQL query statement below

with data_table as (
    select e.*,d.name as dept_name from employee as e 
    join department as d on e.departmentid=d.id),

    data_table_2 as (
    select *,
    dense_rank() over(partition by departmentid order by salary desc) as ranking from data_table)

    select dept_name as Department,name as Employee,salary as Salary from data_table_2 where ranking<=3;