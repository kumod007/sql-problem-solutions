# Write your MySQL query statement below


#Method 1: Using Windows Function
with table_1 as (
select *,sum(weight) over(order by turn) as total_weight from queue)

select person_name from table_1 
where total_weight<=1000 order by total_weight desc limit 1;