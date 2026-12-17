# Write your MySQL query statement below

-- Method 1: Using Windows Function
-- with table_1 as (
--     select e.*,d.name as Department from employee as e join department as d on e.departmentid=d.id),
--     table_2 as (
--     select *,
--     dense_rank() over(partition by departmentid order by salary desc) as ranking from table_1)
--     select Department,name as Employee,salary as Salary from table_2 where ranking<=3;



-- Method 2: Using Correlated Query
with table_1 as (
select * from employee as e1
where (select count(distinct salary) from employee as e2 where e1.departmentid=e2.departmentid 
        and e2.salary>e1.salary)<3)

select d.name as Department,t1.name as Employee,t1.salary as Salary from table_1 as t1
join department as d on t1.departmentid=d.id;