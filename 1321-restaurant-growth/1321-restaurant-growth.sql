# Write your MySQL query statement below

-- Method 1: Using Windows Function
with data_table as(
    select visited_on,sum(amount) as amount from customer group by visited_on),
table_2 as (select visited_on,
sum(amount) over(order by visited_on rows between 6 preceding and current row) as amount,
round(avg(amount) over(order by visited_on rows between 6 preceding and current row),2) as average_amount from data_table)

    select * from table_2 where visited_on>=(select date_add(min(visited_on),interval 6 day) from customer)









#Method 2: Using Self Join
