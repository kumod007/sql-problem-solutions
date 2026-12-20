# Write your MySQL query statement below


-- Method 1: Using Joins
select s.product_id,f.first_year,s.quantity,s.price from sales as s
join (select product_id,min(year) as first_year from sales group by product_id) as f
on s.product_id=f.product_id and s.`year`=f.first_year;

-- Method 2: Using Windows Function
-- select product_id,year as first_year,quantity,price from (
--     select *, rank() over(partition by product_id order by year asc) as ranking from sales) as table_1
-- where ranking=1;


-- Method 3: Using Correlated Query
-- select s1.product_id,s1.year as first_year,s1.quantity,s1.price from sales as s1
-- where year = (select min(year) from sales as s2 where s1.product_id=s2.product_id);
