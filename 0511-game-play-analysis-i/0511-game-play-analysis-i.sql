# Write your MySQL query statement below

-- Method 1: Using Group By
select player_id,min(event_date) as first_login from activity
group by player_id;
