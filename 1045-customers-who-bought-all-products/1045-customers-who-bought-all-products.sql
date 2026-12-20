# Write your MySQL query statement below


-- Method 1: Using Subquery
select distinct customer_id from customer group by customer_id
having count(distinct product_key)=(select count(distinct product_key) from product);



-- Method 2: With Join
-- select customer_id from customer as c
-- join product as p on c.product_key=p.product_key
-- group by customer_id having count(distinct p.product_key)=(select count(distinct product_key) from product);


