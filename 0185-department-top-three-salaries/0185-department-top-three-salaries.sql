# Write your MySQL query statement below

-- Method 1: Using Windows Function
-- with table_1 as (select *,
-- dense_rank() over(partition by departmentid order by salary desc) as ranking from employee)
-- select d.name as Department,t.name as Employee,t.salary as Salary
-- from table_1 as t join department as d on t.departmentid=d.id where t.ranking<=3;


-- Method 2: Using Correlated Query
-- with table_1 as (select * from Employee as e1
-- where (select count(distinct e2.salary) from employee as e2 
--             where e1.departmentid=e2.departmentid and e2.salary>e1.salary)<=2)
-- select d.name as Department,t.name as Employee,t.salary as Salary
-- from department as d join table_1 as t on d.id=t.departmentid;



-- Method 3: Using Self Join
with table_1 as (
select e1.departmentid,e1.id,e1.name,e1.salary from employee as e1
left join employee as e2 on e1.departmentid=e2.departmentid and e2.salary>e1.salary
group by e1.departmentid,e1.id,e1.name,e1.salary having count(distinct e2.salary)<3)

select d.name as Department,t.name as Employee,t.salary as Salary from table_1 as t
join department as d on t.departmentid=d.id;
