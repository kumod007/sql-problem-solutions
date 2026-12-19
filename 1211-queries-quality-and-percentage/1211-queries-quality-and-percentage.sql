# Write your MySQL query statement below

-- Method 1: Using Group By
-- select query_name,
--     round(avg(rating/`position`),2) as quality,
--     round(100*sum(case when rating<3 then 1 else 0 end)/count(*),2) as poor_query_percentage
-- from queries group by query_name;



-- Method 2:
select query_name,
    round(avg(rating/`position`),2) as quality,
    round(100*sum(rating<3)/count(*),2) as poor_query_percentage
from queries group by query_name;