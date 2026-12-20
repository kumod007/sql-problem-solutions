# Write your MySQL query statement below

-- Method 1: Using Regexp
select* from products where regexp_like(description,'\\bSN[0-9]{4}-[0-9]{4}\\b','c') order by product_id