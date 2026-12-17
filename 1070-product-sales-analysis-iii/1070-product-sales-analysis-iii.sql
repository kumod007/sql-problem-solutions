# Write your MySQL query statement below


-- Method 1: Using Joins
-- select s.product_id,t1.first_year,s.quantity,s.price from sales as s
-- join (select product_id,min(year) as first_year from sales group by product_id) as t1
-- on s.year=t1.first_year and s.product_id=t1.product_id;


-- Method 2: Using Windows Function
with table_1 as (
select *,row_number() over(partition by product_id order by year asc) as ranking from sales)

select distinct s.product_id,s.year as first_year,s.quantity,s.price from table_1 as t1
join sales as s on t1.product_id=s.product_id and t1.year=s.year
where t1.ranking=1;