# Write your MySQL query statement below


-- Method 1: Using length
-- select tweet_id from tweets where length(content)>15;

-- Method 2: Using Char_length
select tweet_id from tweets where char_length(content)>15;