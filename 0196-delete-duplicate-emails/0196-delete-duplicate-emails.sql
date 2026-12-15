# Write your MySQL query statement below


-- Solution 1: Using joins
-- delete t1 
-- from person as t1
-- join person as t2 on t1.email=t2.email
-- where t1.id>t2.id;

-- Solution 2: Using Sub Query
-- delete from person 
-- where id not in 
-- (select min_id from (select min(id) as min_id from person group by email) as table_1);


-- Solution 3: WIndows Function
delete from person 
where id  in (
    select id from(
        select id,row_number() over(partition by email order by id) as ranking from person) as table_1
where ranking>1);