# Write your MySQL query statement below


-- Method 1: Using Windows Function
select person_name from (
    select *,sum(weight) over(order by turn) as weight_total from queue) as table_1 
where weight_total<=1000 order by turn desc limit 1;

#Method 2: Using Self Join
