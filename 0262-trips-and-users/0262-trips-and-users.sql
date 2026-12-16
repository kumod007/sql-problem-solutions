# Write your MySQL query statement below

-- Method 1: Using CTE
-- with main_table as (
--     select * from trips where
--     client_id not in (select distinct users_id from users where banned="Yes") and
--     driver_id not in (select distinct users_id from users where banned="Yes") and
--     request_at between "2013-10-01" and "2013-10-03" )

-- select request_at as Day,
--     round(sum(case when status<>"Completed" then 1 else 0 end)/count(*),2) as `Cancellation Rate`
--  from main_table group by request_at;



-- Method 2: Using Joins
with main_table as (
select t.* from trips as t
join users as u1 on t.client_id=u1.users_id and u1.banned<>"Yes"
join users as u2 on t.driver_id=u2.users_id and u2.banned<>"Yes"
where t.request_at between "2013-10-01" and "2013-10-03")

select request_at as Day,
    round(sum(case when status<>"Completed" then 1 else 0 end)/count(*),2) as `Cancellation Rate`
 from main_table group by request_at;
