# Write your MySQL query statement below

with table_1 as (
select customer_id,min(order_date) as min_date from delivery group by customer_id),
table_2 as (
select t1.customer_id,d.order_date,d.customer_pref_delivery_date from table_1 as t1 
inner join delivery as d on t1.customer_id=d.customer_id and t1.min_date=d.order_date)

select round(100*sum(case when order_date=customer_pref_delivery_date then 1 else 0 end)/count(*),2) as 
immediate_percentage from table_2;