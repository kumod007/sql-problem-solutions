# Write your MySQL query statement below

#Method 1: Using Windows Function
with table_1 as (
select visited_on,sum(amount) as amount from customer group by visited_on order by visited_on),

table_2 as (
select *,
    sum(amount) over(order by visited_on rows between 6 preceding and current row) as total_amount,
    round(avg(amount) over(order by visited_on rows between 6 preceding and current row),2) as avg_amount
from table_1)

select visited_on,total_amount as amount,avg_amount as average_amount from table_2
where visited_on>=(select date_add(min(visited_on), interval 6 day) from customer);