# Write your MySQL query statement below

-- Method 1: Using Joins
-- select u.name,ifnull(sum(r.distance),0) as travelled_distance from users as u
-- left join rides as r on u.id=r.user_id
-- group by u.id,u.name order by travelled_distance desc,u.name;


-- Method 2: Using Correlated Query
select u.name, ifnull((select sum(r.distance) from rides as r where r.user_id=u.id),0) as travelled_distance
from users as u
group by u.id,u.name order by travelled_distance desc,name;