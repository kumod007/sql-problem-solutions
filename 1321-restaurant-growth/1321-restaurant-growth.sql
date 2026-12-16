# Write your MySQL query statement below

#Method 1: Using Windows Function
-- with table_1 as (
-- select visited_on,sum(amount) as amount from customer group by visited_on order by visited_on),
-- table_2 as (
-- select *,
--     sum(amount) over(order by visited_on rows between 6 preceding and current row) as total_amount,
--     round(avg(amount) over(order by visited_on rows between 6 preceding and current row),2) as avg_amount
-- from table_1)
-- select visited_on,total_amount as amount,avg_amount as average_amount from table_2
-- where visited_on>=(select date_add(min(visited_on), interval 6 day) from customer);


#Method 2: Using Self Join
with table_1 as (select visited_on,sum(amount) as amount from customer group by visited_on order  by visited_on)

select t1.visited_on,sum(t2.amount) as amount, round(sum(t2.amount)/7,2) as average_amount from table_1 as t1
join table_1 as t2 on t2.visited_on>=date_sub(t1.visited_on,interval 6 day) and t2.visited_on<=t1.visited_on
where t1.visited_on>= (select date_add(min(visited_on),interval 6 day) from customer)
group by t1.visited_on order by t1.visited_on;