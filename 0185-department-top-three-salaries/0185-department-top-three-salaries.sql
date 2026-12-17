# Write your MySQL query statement below

-- Method 1: Using Windows Function
with table_1 as (
    select e.*,d.name as Department from employee as e join department as d on e.departmentid=d.id),
    table_2 as (
    select *,
    dense_rank() over(partition by departmentid order by salary desc) as ranking from table_1)

    select Department,name as Employee,salary as Salary from table_2 where ranking<=3;
