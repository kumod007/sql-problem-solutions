# Write your MySQL query statement below


-- Method 1: Using Windows Function
-- select person_name from (
--     select *,sum(weight) over(order by turn) as weight_total from queue) as table_1 
-- where weight_total<=1000 order by turn desc limit 1;


#Method 2: Using Correlated Query
-- select person_name from (
-- select *,
--     (select sum(q2.weight) from queue as q2 where q1.turn>=q2.turn) as weight_total
-- from queue as q1 having weight_total<=1000 order by turn desc limit 1) as table_2;


-- Method 3: Using Self Join
select q1.person_name from queue as q1
join queue as q2 on q1.turn>=q2.turn
group by q1.turn,q1.person_name having sum(q2.weight)<=1000 
order by sum(q2.weight) desc limit 1;