# Write your MySQL query statement below

-- Method 1: Own Logic
-- with table_1 as(select product_id,new_price,
--     rank() over(partition by product_id order by change_date desc) as ranking
--     from products where change_date<="2019-08-16")

--     select distinct p.product_id,ifnull(t.new_price,10) as price from products as p
--     left join table_1 as t on p.product_id=t.product_id and t.ranking=1;



-- Method 2: Using correlated query
-- select distinct p1. product_id,
--     ifnull((select new_price from products as p2 where p1.product_id=p2.product_id
--     and p2.change_date<="2019-08-16" order by p2.change_date desc limit 1),10) as price
-- from products as p1;



-- Method 3: 
with table_1 as (
select product_id,new_price as price from products where (product_id,change_date) in 
(select product_id,max(change_date) from products where change_date<="2019-08-16"
group by product_id))

select * from table_1
union
select product_id, 10 as price from products where product_id not in (select product_id from table_1);