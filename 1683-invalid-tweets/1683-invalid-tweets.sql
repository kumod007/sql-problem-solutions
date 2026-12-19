# Write your MySQL query statement below


-- Method 1: Using length
select tweet_id from tweets where length(content)>15;