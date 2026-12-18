# Write your MySQL query statement below

-- Method 1: Using Subquery + Joins
-- select name from salesperson where sales_id not in (
--     select o.sales_id from company as c
--     join orders as o on c.com_id=o.com_id
--     where c.name="red");


-- Method 2: Using Subquery only 
-- select name from salesperson where sales_id not in (
--     select sales_id from orders where com_id in (
--         select com_id from company where name="red"));


-- Method 3:
select sp.name from salesperson as sp
left join orders as o on sp.sales_id=o.sales_id
left join company as c on o.com_id=c.com_id and c.name="RED"
group by sp.sales_id,sp.name having count(c.com_id)=0;