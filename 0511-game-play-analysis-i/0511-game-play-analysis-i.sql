# Write your MySQL query statement below

-- Method 1: Using Group By
-- select player_id,min(event_date) as first_login from activity group by player_id;


-- Method 2: Using WIndows Function
select player_id,event_date as first_login from (
select *,row_number() over(partition by player_id order by event_date)as ranking from activity) as table_1
where ranking=1;
