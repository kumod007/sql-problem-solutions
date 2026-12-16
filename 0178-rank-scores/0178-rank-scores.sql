# Write your MySQL query statement below

-- Method 1: Using Windows Function
select score,dense_rank() over(order by score desc) as `rank` from scores order by score desc;