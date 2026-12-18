# Write your MySQL query statement below

-- Method 1: Using Left Join
-- select e.name,b.bonus from employee as e
-- left join bonus as b on e.empid=b.empid
-- where b.bonus<1000 or b.bonus is null;


-- Method 2: Using Correlated query
select * from (
    select e.name,(select b.bonus from bonus as b where e.empid=b.empid) as bonus from employee as e) as table_1
where bonus is null or bonus<1000;
