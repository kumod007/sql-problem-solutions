# Write your MySQL query statement below

-- Method 1: Own Logic
with table_1 as(select product_id,new_price,
    rank() over(partition by product_id order by change_date desc) as ranking
    from products where change_date<="2019-08-16")

    select distinct p.product_id,ifnull(t.new_price,10) as price from products as p
    left join table_1 as t on p.product_id=t.product_id and t.ranking=1;





-- Method 2: Using correlated query
-- select p1.product_id,
--         ifnull((select p2.new_price as price from products as p2
--          where p1.product_id=p2.product_id and p2.change_date<="2019-08-16"
--          order by p2.change_date desc limit 1),10) as price
--  from (select distinct product_id from products) as p1;


-- Method 3: Using Windows Function
-- with table_1 as (
-- select product_id,new_price from (
-- select *,
--  row_number() over(partition by product_id order by change_Date desc) as ranking
--  from products where change_date<="2019-08-16") as t1
-- where ranking=1)
-- select distinct p.product_id,ifnull(t1.new_price,10) as price from products as p
-- left join table_1 as t1 on p.product_id=t1.product_id;

