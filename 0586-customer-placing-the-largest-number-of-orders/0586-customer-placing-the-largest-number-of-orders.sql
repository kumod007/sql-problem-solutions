# Write your MySQL query statement below


-- Method 1: Using Group By
-- select customer_number from orders group by customer_number order by count(*) desc limit 1;


-- Method 2: Using Windows Function
select customer_number from (
select customer_number,rank() over(order by count(*) desc) as ranking from orders group by customer_number) as table_1
where ranking=1;