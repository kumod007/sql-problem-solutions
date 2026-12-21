# Write your MySQL query statement below

-- Method 1:
select 
    date_format(trans_date,"%Y-%m") as month,
    country,
    count(*) as trans_count,
    sum(state="approved") as approved_count,
    sum(amount) as trans_total_amount,
    ifnull(sum(case when state="approved" then amount end),0) as approved_total_amount
from transactions group by date_format(trans_date,"%Y-%m"),country; 