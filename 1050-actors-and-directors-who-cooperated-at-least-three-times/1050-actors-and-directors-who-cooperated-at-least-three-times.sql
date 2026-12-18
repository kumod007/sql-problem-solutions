# Write your MySQL query statement below

-- Method 1: Using Group By
-- select actor_id,director_id from actordirector group by actor_id,director_id having count(*)>=3;


-- Method 2: Using Correlated Count
select distinct actor_id,director_id from actordirector as ad1
where (select count(*) from actordirector as ad2 where ad1.actor_id=ad2.actor_id and ad1.director_id=ad2.director_id)>=3;