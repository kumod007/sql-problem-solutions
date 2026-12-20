# Write your MySQL query statement below

-- Method 1: Using Windows Function
-- with table_1 as (
--     select e.*,d.name as Department from employee as e join department as d on e.departmentid=d.id),
--     table_2 as (
--     select *,
--     rank() over(partition by departmentID order by salary desc)as ranking from table_1)
--     select Department,name as Employee, salary as Salary from table_2 where ranking=1;


-- Method 2: Using Correlated Query
-- with table_1 as (
-- select * from employee as e1
-- where salary=(select max(salary) from employee as e2 where e1.departmentid=e2.departmentid group by e2.departmentid))
-- select d.name as Department, t1.name as Employee, t1.salary as Salary from table_1 as t1
-- join department as d on t1.departmentid=d.id;



-- Method 3: Using Group By concept
-- with table_1 as (
-- select e.departmentid,d.name as Department,max(salary) as Salary from employee as e
-- join department as d on  d.id=e.departmentid 
-- group by e.departmentid,d.name)
-- select Department, name as Employee, e2.Salary from table_1 as t1
-- join employee as e2 on t1.departmentid=e2.departmentid and e2.salary=t1.salary;


-- Method 4: Using Correlated Subquery Logic 2
-- with table_1 as (
-- select * from employee as e1
-- where (select count(distinct salary) from employee as e2 where e1.departmentid=e2.departmentid
--         and e2.salary>e1.salary order by e2.salary desc)=0)

-- select d.name as Department,t1.name as Employee,t1.salary as Salary from table_1 as t1 
-- join department as d on t1.departmentid=d.id;



-- Method 1:
with table_1 as (
select e.*,d.name as Department,
rank() over(partition by e.departmentid order by salary desc) as ranking 
from employee as e join department as d on e.departmentid=d.id)

select Department,name as Employee,salary as Salary from table_1 where ranking=1; 

