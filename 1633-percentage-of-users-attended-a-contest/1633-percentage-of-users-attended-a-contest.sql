# Write your MySQL query statement below

-- Method 1: Using Group By
-- select contest_id,round(100*count(user_id)/(select count(*) from users),2)  as percentage
-- from register group by contest_id order by percentage desc,contest_id;


-- Method 2: Using Cross join
select contest_id, round(100*reg_users/total_users,2)as percentage from 
(select contest_id,count(*) as reg_users from register group by contest_id) as t1
cross join (select count(*) as total_users from users) as t2
order by percentage desc,contest_id;