# Write your MySQL query statement below

-- Method 1: Using Group By
select user_id,count(follower_id) as followers_count from followers group by user_id order by user_id;