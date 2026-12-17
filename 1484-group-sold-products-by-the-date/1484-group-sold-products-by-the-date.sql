# Write your MySQL query statement below


with table_1 as (select distinct * from activities)
select sell_date,count(*) as num_sold, group_concat(product order by product separator ",") as products
from table_1 group by sell_date order by sell_date;



