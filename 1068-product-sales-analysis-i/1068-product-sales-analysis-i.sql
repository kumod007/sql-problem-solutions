# Write your MySQL query statement below


-- Method 1: Using Joins
-- select p.product_name,s.year,s.price from sales as s join product as p on s.product_id=p.product_id;


-- Method 2: Using Correlated Query
select 
    (select product_name from product as p where p.product_id=s.product_id) as product_name,
    s.year,s.price from sales as s;