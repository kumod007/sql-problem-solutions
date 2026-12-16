# Write your MySQL query statement below


#Method 1: Using Windows Function
-- with table_1 as (
-- select *,sum(weight) over(order by turn) as total_weight from queue)
-- select person_name from table_1 
-- where total_weight<=1000 order by turn desc limit 1;


#Method 2: Using Self Join
with table_1 as (
select q1.turn,q1.person_id,q1.person_name,sum(q2.weight)as total_weight from Queue as q1
join Queue as q2 on q2.turn<=q1.turn
group by q1.turn,q1.person_id,q1.person_name 
having total_weight<=1000 order by q1.turn desc)

select person_name from table_1 limit 1;