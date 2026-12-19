# Write your MySQL query statement below


-- Method 1: 
select * from users where regexp_like(email, '^[A-Za-z0-9_]+@[A-Za-z]+[.]com$') order by user_id;