# Write your MySQL query statement below


select p.product_name,t.unit from (
select product_id,date_format(order_Date,"%Y-%m") as month,
        sum(unit) as unit from orders where order_Date between "2020-02-01" and "2020-02-29"
        group by product_id,date_format(order_Date,"%Y-%m") having sum(unit)>=100) as t
join products as p on t.product_id=p.product_id;