# Write your MySQL query statement below

-- Method 1: Using Group By + Joins
-- select p.product_name,t.unit from (
-- select product_id,date_format(order_Date,"%Y-%m") as month,
--         sum(unit) as unit from orders where order_Date between "2020-02-01" and "2020-02-29"
--         group by product_id,date_format(order_Date,"%Y-%m") having sum(unit)>=100) as t
-- join products as p on t.product_id=p.product_id;


-- Method 2: Using 
select p.product_name,sum(o.unit) as unit from products as p
join orders as o on p.product_id=o.product_id
where date_format(o.order_Date,"%Y-%m")="2020-02"
group by p.product_id,p.product_name
having unit>=100;