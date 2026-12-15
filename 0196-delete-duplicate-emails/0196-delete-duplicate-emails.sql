# Write your MySQL query statement below


-- Solution 1: Using joins
-- delete t1 
-- from person as t1
-- join person as t2 on t1.email=t2.email
-- where t1.id>t2.id;

-- Solution 2: Using Sub Query
delete from person 
where id not in 
(select min_id from (select min(id) as min_id from person group by email) as table_1);