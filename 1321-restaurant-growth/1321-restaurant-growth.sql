# Write your MySQL query statement below

-- Method 1: Using Windows Function
-- with data_table as(
--     select visited_on,sum(amount) as amount from customer group by visited_on),
-- table_2 as (select visited_on,
-- sum(amount) over(order by visited_on rows between 6 preceding and current row) as amount,
-- round(avg(amount) over(order by visited_on rows between 6 preceding and current row),2) as average_amount from data_table)

--     select * from table_2 where visited_on>=(select date_add(min(visited_on),interval 6 day) from customer)


-- Method 2: Using Self Join
-- with table_1 as (
--     select visited_on,sum(amount) as amount from customer group by visited_on),
--     table_2 as (
--     select t1.visited_on,sum(t2.amount) as amount, round(avg(t2.amount),2) as average_amount
--     from table_1 as t1 join  table_1 as t2 
--     on t2.visited_on between date_sub(t1.visited_on,interval 6 day) and t1.visited_on
--     group by t1.visited_on order by t1.visited_on)
--     select * from table_2 where visited_on>=(select date_add(min(visited_on),interval 6 day) from customer);


-- Method 3: Using Correlated Query
with table_1 as (
    select visited_on,sum(amount) as amount from customer group by visited_on),
    table_2 as (select visited_on,(select sum(t2.amount) from table_1 as t2 
    where t2.visited_on between date_sub(t1.visited_on,interval 6 day) and t1.visited_on) as amount from table_1 as t1)

    select *,round(amount/7,2) as average_amount from table_2 
    where visited_on>=(select date_add(min(visited_on),interval 6 day) from customer);