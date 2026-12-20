# Write your MySQL query statement below


-- Method 1: Using Joins + Subquery
-- select u.user_id as buyer_id,u.join_date,ifnull(t.cnt,0) as orders_in_2019 from users as u
-- left join (select buyer_id,count(*) as cnt from orders 
--                 where year(order_date)=2019 group by buyer_id) as t
-- on u.user_id=t.buyer_id;


-- Method 2: Using Correlated QUery
select u.user_id as buyer_id,u.join_date,
    ifnull((select count(*) from orders as o 
        where o.buyer_id=u.user_id and year(o.order_date)=2019),0) as orders_in_2019
from users as u;