# Write your MySQL query statement below


-- Method 1: Using Group By
-- select email from person group by email having count(*)>1

-- Method 2: Using Correlated Query + Exists
-- select distinct email from person as p1
-- where exists (select 1 from person as p2 where p1.email=p2.email and p2.id>p1.id);

-- Method 3: Using Correlated Query + where
-- select distinct email from person as p1
-- where (select count(email) from person as p2 where p1.email=p2.email)>1;

-- Method 4: Using Self Join
select distinct p1.email from person as p1
join person as p2 on p1.email=p2.email and p2.id>p1.id;