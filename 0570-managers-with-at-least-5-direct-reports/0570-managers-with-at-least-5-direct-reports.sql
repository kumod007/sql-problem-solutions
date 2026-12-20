# Write your MySQL query statement below


-- Method 1: Using Sub-Query
-- select name from employee where id in (
-- select managerid from employee group by managerid having count(*)>=5);


-- Method 2: Using Joins
-- select m.name from employee as e
-- join employee as m on e.managerid=m.id
-- group by m.id,m.name having count(*)>=5;


-- Method 3: Using Correlated Query
select name from employee as e
where (select count(*) from employee as m where m.managerid=e.id)>=5; 