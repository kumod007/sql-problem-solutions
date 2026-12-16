# Write your MySQL query statement below

-- Method 1: Using WIndows Function
-- with data_table as (
--     select e.*,d.name as dept_name from employee as e 
--     join department as d on e.departmentid=d.id),
--     data_table_2 as (
--     select *,
--     dense_rank() over(partition by departmentid order by salary desc) as ranking from data_table)
--     select dept_name as Department,name as Employee,salary as Salary from data_table_2 where ranking<=3;




-- Method 2: Using Self Join
with data_table as (
    select e.*,d.name as dept_name from employee as e
    join department as d on e.departmentid=d.id)


select t1.dept_name as Department,t1.name as Employee,t1.salary as Salary from data_table as t1
where (select count(distinct t2.salary) from employee as t2
        where t2.departmentid=t1.departmentid and t2.salary>t1.salary)<3