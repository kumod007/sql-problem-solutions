# Write your MySQL query statement below

-- Method 1: Using Joins + Group By
select p.product_id,ifnull(round(sum(p.price*s.units)/sum(s.units),2),0) as average_price
from prices as p
left join unitssold as s on p.product_id=s.product_id and
s.purchase_date between p.start_date and p.end_date
group by p.product_id;