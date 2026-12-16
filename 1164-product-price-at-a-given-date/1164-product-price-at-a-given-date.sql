# Write your MySQL query statement below

with table_1 as (
select distinct p1.product_id,p2.new_price,p2.change_date from products as p1 
left join products as p2 on p1.product_id=p2.product_id
where p2.change_date<="2019-08-16" order by p2.change_date desc),

table_2 as (
select product_id,
    case
        when change_date=max(change_date) then new_price else null end as price
from table_1 group by product_id)

select distinct t2.product_id,ifnull(t1.price,10)as price from products as t2
left join table_2 as t1 on t2.product_id=t1.product_id;