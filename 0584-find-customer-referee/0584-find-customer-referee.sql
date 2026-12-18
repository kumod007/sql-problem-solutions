# Write your MySQL query statement below


-- Method 1: Using Where
-- select name from customer where referee_id <>2 or referee_id  is null;


-- Method 2: Using subquery
-- select c1.name from customer as c1
-- where id in (select id from customer as c2 where c2.referee_id is null or c2.referee_id<>2)


-- Method 3: Using Null Safe Operator
-- select name from customer where not(referee_id<=>2);

-- Method 4: Using Coalesce
select name from customer where coalesce(referee_id,0)<>2;