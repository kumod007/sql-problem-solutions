# Write your MySQL query statement below

-- Method 1: OWn Logic
-- with table_1 as (
-- select distinct p1.product_id,p2.new_price,p2.change_date from products as p1 
-- left join products as p2 on p1.product_id=p2.product_id
-- where p2.change_date<="2019-08-16" order by p2.change_date desc),

-- table_2 as (
-- select product_id,
--     case
--         when change_date=max(change_date) then new_price else null end as price
-- from table_1 group by product_id)

-- select distinct t2.product_id,ifnull(t1.price,10)as price from products as t2
-- left join table_2 as t1 on t2.product_id=t1.product_id;


-- Method 2: Using correlated query
-- select p1.product_id,
--         ifnull((select p2.new_price as price from products as p2
--          where p1.product_id=p2.product_id and p2.change_date<="2019-08-16"
--          order by p2.change_date desc limit 1),10) as price
--  from (select distinct product_id from products) as p1;


-- Method 3: Using Windows Function

with table_1 as (
select product_id,new_price from (
select *,
 row_number() over(partition by product_id order by change_Date desc) as ranking
 from products where change_date<="2019-08-16") as t1
where ranking=1)

select distinct p.product_id,ifnull(t1.new_price,10) as price from products as p
left join table_1 as t1 on p.product_id=t1.product_id;

