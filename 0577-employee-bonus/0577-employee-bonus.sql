# Write your MySQL query statement below

-- Method 1: Using Left Join
select e.name,b.bonus from employee as e
left join bonus as b on e.empid=b.empid
where b.bonus<1000 or b.bonus is null;



