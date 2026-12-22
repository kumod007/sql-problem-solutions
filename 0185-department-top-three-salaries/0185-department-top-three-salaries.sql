# Write your MySQL query statement below

-- Method 1: Using Windows Function
with table_1 as (select *,
dense_rank() over(partition by departmentid order by salary desc) as ranking from employee)
select d.name as Department,t.name as Employee,t.salary as Salary
from table_1 as t join department as d on t.departmentid=d.id where t.ranking<=3;





-- Method 2: Using Correlated Query


-- Method 3: Using Self Join

