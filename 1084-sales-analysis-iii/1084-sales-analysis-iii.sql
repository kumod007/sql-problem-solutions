# Write your MySQL query statement below

-- Method 1: Using joins and subquery 
-- select distinct p.product_id,p.product_name from product as p
-- join sales as s on p.product_id=s.product_id
-- where s.sale_date between "2019-01-01" and "2019-03-31"
-- and p.product_id not in (select product_id from sales where sale_date not between "2019-01-01" and "2019-03-31");


-- Method 2: Using Subquery only
-- select product_id,product_name from product where product_id in (
--     select product_id from sales where product_id not in (
--         select product_id from sales where sale_date<"2019-01-01" or sale_date>"2019-03-31"));


-- Method 3: Using Group By Logic
-- select product_id,product_name from product where product_id in (
--     select product_id from sales group by product_id having min(sale_date)>="2019-01-01" and max(sale_date)<="2019-03-31");


-- Method 4: Using Correlted Query 
select product_id,product_name from product as p
where not exists (
    select 1 from sales as s where p.product_id=s.product_id and s.sale_date not between "2019-01-01" and "2019-03-31") and exists (
        select 1 from sales as s where p.product_id=s.product_id);
