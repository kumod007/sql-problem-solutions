# Write your MySQL query statement below

-- Method 1: Using Functions
-- select user_id,concat(upper(left(name,1)),lower(right(name,length(name)-1))) as name from users order by user_id;


-- Method 2: Using Logic 2
select user_id,insert(lower(name),1,1,upper(left(name,1))) as name from users order by user_id;