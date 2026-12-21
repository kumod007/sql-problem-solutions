# Write your MySQL query statement below


with table_1 as (
    select s.product_id,p.category,s.quantity,s.price,
    case when month(s.sale_date) in (12,1,2) then "Winter"
         when month(s.sale_date) in (3,4,5) then "Spring"
         when month(s.sale_date) in (6,7,8) then "Summer"
         else "Fall" end as season from sales as s
    join products as p on s.product_id=p.product_id),

table_2 as (
select season,category,sum(quantity) as total_quantity,sum(quantity*price) as total_revenue 
from table_1 group by season,category)

select * from table_2 as t1
where not exists (select 1 from table_2 as t2 where
                t1.season=t2.season and (t2.total_quantity>t1.total_quantity or 
                t2.total_quantity=t1.total_quantity and t2.total_revenue>t1.total_revenue))
order by t1.season;