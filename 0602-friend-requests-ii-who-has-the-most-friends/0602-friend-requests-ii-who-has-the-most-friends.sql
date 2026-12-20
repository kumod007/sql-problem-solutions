# Write your MySQL query statement below

-- Method 1: Using Union ALL Concept
-- with table_1 as (
--     select requester_id  as id,count(*) as a from requestAccepted group by requester_id 
--     Union all
--     select accepter_id as id,count(*)as a from requestAccepted group by accepter_id)
--     select id,sum(a) as num from table_1 group by id order by num desc limit 1;



-- Method 2: Using Union ALl Logic 2
with table_1 as (
    select requester_id as id from RequestAccepted
    union all
    select accepter_id as id from RequestAccepted),

    table_2 as (
        select id,count(*) as cnt,
        rank() over(order by count(*) desc) as ranking from table_1 group by id)

    select id,cnt as num from table_2 where ranking=1;

-- Method 3: Correlated SubQuery
-- with table_1 as (
--     select requester_id as id from RequestAccepted
--     union all
--     select accepter_id as id from RequestAccepted),

--     table_2 as (
--     select distinct id,
--         (select count(*) from RequestAccepted as t2
--         where t1.id=t2.requester_id or t1.id=accepter_id
--         group by t1.id) as num
--     from table_1 as t1)
-- select * from table_2 order by num desc limit 1;
