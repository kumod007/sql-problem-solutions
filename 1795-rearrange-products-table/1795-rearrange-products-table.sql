# Write your MySQL query statement below

-- Method 1: Using Union ALL
select * from 
(select product_id,"store1" as store,store1 as price from products
union all
select product_id,"store2" as store,store2 as price from products
union all
select product_id,"store3" as store,store3 as price from products) as table_1 
where price is not null order by product_id;