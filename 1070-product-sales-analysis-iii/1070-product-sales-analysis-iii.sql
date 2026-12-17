# Write your MySQL query statement below


select s.product_id,t1.first_year,s.quantity,s.price from sales as s
join (select product_id,min(year) as first_year from sales group by product_id) as t1
on s.year=t1.first_year and s.product_id=t1.product_id;

