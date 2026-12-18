# Write your MySQL query statement below

-- Method 1: Using Subquery
-- select name as customers from customers 
-- where id not in (select distinct customerid from orders);


-- Method 2: Using Left Join
select c.name as Customers from customers as c
left join orders as o on c.id=o.customerid 
where o.customerid is null;
