# Write your MySQL query statement below


#Method 1: Using Self Join
-- with table_1 as (
-- select player_id,min(event_date) as first_login_date from activity group by player_id order by player_id)

-- select round(count(distinct t1.player_id)/(select count(distinct player_id) from activity),2) as fraction 
-- from table_1 as t1
-- join activity as t2 on t1.player_id=t2.player_id
-- where datediff(t2.event_date,t1.first_login_date)=1;


-- Method 2: Using Windos Function
with table_1 as (
select *,
row_number() over(partition by player_id order by event_date) as ranking,
datediff(lead(event_date) over(partition by player_id order by event_date),event_date) as diff from activity)

select round(count(distinct player_id)/(select count(distinct player_id) from activity),2) as fraction
from table_1 where diff=1 and ranking=1;

