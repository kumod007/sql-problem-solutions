# Write your MySQL query statement below


-- Method 1: Using Group By
select sell_date,count(distinct product) as num_sold,
    group_concat(distinct product order by product separator ",") as products
    from activities group by sell_date;