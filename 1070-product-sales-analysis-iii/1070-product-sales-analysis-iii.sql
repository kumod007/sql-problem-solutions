# Write your MySQL query statement below


-- Method 1: Using Joins
-- select s.product_id,t1.first_year,s.quantity,s.price from sales as s
-- join (select product_id,min(year) as first_year from sales group by product_id) as t1
-- on s.year=t1.first_year and s.product_id=t1.product_id;


-- Method 2: Using Windows Function

select product_id,year as first_year,quantity,price from (
    select *, rank() over(partition by product_id order by year asc) as ranking from sales) as table_1
where ranking=1;