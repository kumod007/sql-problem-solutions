# Write your MySQL query statement below

-- Method 1: Using Joins
-- with table_1 as (
--     select customer_id,min(order_date) as first_order_date from delivery group by customer_id)
--     select round(100*sum(d.order_date=d.customer_pref_delivery_date)/count(*),2) as immediate_percentage from delivery as d
--     join table_1 as t on d.customer_id=t.customer_id and t.first_order_date=d.order_date;


-- Method 2: Using Windows Function
-- with table_1 as (
-- select *,rank() over(partition by customer_id order by order_date) as ranking from delivery)
-- select round(100*sum(order_date=customer_pref_delivery_date)/count(*),2) as immediate_percentage from table_1 where ranking=1;


-- Method 3: Using Correlated Query
-- select round(100*sum(order_date=customer_pref_delivery_date)/count(*),2) as immediate_percentage from delivery as d1 where (select count(*) from delivery as d2 
--             where d1.customer_id=d2.customer_id and d1.order_date>d2.order_date)=0;


-- -- Method 4: Using Nested subquery
select round(100*sum(order_date=customer_pref_delivery_date)/count(*),2) as immediate_percentage
from delivery where (customer_id,order_date) in (
    select customer_id,min(order_date) from delivery group by customer_id);
