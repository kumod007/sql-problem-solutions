# Write your MySQL query statement below

-- Method 1: Using Join
-- delete c1
-- from person as c1 join person as c2
-- on c1.email=c2.email and c1.id>c2.id;


-- Method 2: Using Correlated Query + Exists
-- delete from person as p1
-- where exists (select 1 from (select 1 from person as p2 where p1.email=p2.email and p1.id>p2.id)as t1);


-- Method 3: Using Group By
-- delete from person
-- where id not in (select id from(select min(id) as id from person group by email) as t1);


-- Method 4: Using Windows Function
delete from person
where id in (select id from (select id,row_number() over(partition by email order by id) as ranking from person) as t1 where ranking>1)