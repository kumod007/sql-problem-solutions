# Write your MySQL query statement below


-- Method 1: Using Joins + Group By
-- select s.user_id,ifnull(round(sum(c.action="confirmed")/count(*),2),0) as confirmation_rate  
-- from signups as s left join confirmations as c on s.user_id=c.user_id
-- group by s.user_id;


-- Method 2: Using Correlated Query
select s.user_id,
(select ifnull(round(avg(c.action="confirmed"),2),0) from confirmations as c where s.user_id=c.user_id) as confirmation_rate
from signups as s