# Write your MySQL query statement below

-- Method 1: Using Joins
-- select u.name,sum(t.amount) as balance from users as u
-- join transactions as t on u.account=t.account
-- group by u.account,u.name having balance>10000;


-- Method 2: Using Correlated Query
select name, (select sum(t.amount) from transactions as t where t.account=u.account) as balance
from users as u group by u.account,u.name having balance>10000;