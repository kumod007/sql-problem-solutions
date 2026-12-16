# Write your MySQL query statement below

with table_1 as (
select requester_id ,count(accepter_id) as cnt from RequestAccepted group by requester_id
union all
select accepter_id,count(requester_id ) as cnt from RequestAccepted group by accepter_id),

table_2 as (select requester_id,sum(cnt) as num from table_1 group by requester_id)

select requester_id as id,num from table_2 where num=(select max(num) from table_2);