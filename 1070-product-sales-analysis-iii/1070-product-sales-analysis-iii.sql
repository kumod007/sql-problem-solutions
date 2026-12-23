

-- with table_1 as (
-- select product_id,min(`year`) as first_year from sales group by product_id)

-- select t.product_id,t.first_year,s.quantity,s.price from sales as s
-- join table_1 as t on s.product_id=t.product_id and s.`year`=t.`first_year`;



with table_1 as (
select product_id,min(`year`) as first_year from sales group by product_id)

select product_id,`year` as first_year, quantity,price from sales where
(product_id,`year`) in (Select * from table_1);
