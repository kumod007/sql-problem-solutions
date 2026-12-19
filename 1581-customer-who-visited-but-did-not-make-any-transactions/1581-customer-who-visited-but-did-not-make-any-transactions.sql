# Write your MySQL query statement below


-- Method 1: Using Group BY
-- select customer_id,count(visit_id) as count_no_trans from visits
-- where visit_id not in (select visit_id from transactions)
-- group by customer_id;



-- Method 2: Using Joins
-- select customer_id,count(*) as count_no_trans from visits as v
-- left join transactions as t on v.visit_id=t.visit_id
-- where t.visit_id is null group by customer_id;


-- Method 3: Using correlted query
-- select customer_id,count(*) as count_no_trans from visits as v
-- where visit_id not in (select visit_id from transactions as t where v.visit_id=t.visit_id)
-- group by customer_id;


-- Method 4: Using Excepts
select customer_id,count(visit_id) as count_no_trans from visits
where visit_id in (select visit_id from visits except select visit_id from transactions)
group by customer_id;