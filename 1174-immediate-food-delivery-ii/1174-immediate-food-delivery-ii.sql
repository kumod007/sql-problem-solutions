# Write your MySQL query statement below


with table_1 as (select customer_id,min(order_date) as first_order from delivery group by customer_id)

select round(100*count(*)/(select count(*) from table_1),2) as immediate_percentage  from table_1 as t1
join delivery as d on t1.customer_id=d.customer_id and t1.first_order=d.customer_pref_delivery_date;
