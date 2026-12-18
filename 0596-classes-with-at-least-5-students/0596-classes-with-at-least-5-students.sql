# Write your MySQL query statement below

-- Method 1: Using Group By
-- select class from courses group by class having count(*)>=5;


-- Method 2: Using Correlated Query
-- select distinct c1.class from courses as c1
-- where (select count(*) from courses as c2 where c1.class=c2.class)>=5;


-- Method 3: Using Windows Function
select distinct class from (
    select class, count(*) over(partition by class) as cnt from courses) as table_1
where cnt>=5;