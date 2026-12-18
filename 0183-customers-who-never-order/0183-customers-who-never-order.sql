# Write your MySQL query statement below

-- Method 1: Using Subquery
-- select name as customers from customers 
-- where id not in (select distinct customerid from orders);

-- Method 2: Using Left Join
-- select c.name as Customers from customers as c
-- left join orders as o on c.id=o.customerid 
-- where o.customerid is null;

-- Method 3: Using Correlated Query
-- select name as Customers from customers as c
-- where not exists (select 1 from orders as o where c.id=o.customerid);

-- Method 4: Using Correlated query + Where
-- select name as Customers from customers as c
-- where (select count(o.customerid) from orders as o where c.id=o.customerid)=0;

-- Method 5: Using Correlated Query
-- select name as Customers from customers as c
-- where c.id>all(select o.customerid from orders as o where c.id=o.customerid);

-- Method 6: Using Except
select name as Customers from customers
where id in (select id from customers except select customerid from orders);