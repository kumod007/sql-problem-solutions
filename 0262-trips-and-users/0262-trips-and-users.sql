# Write your MySQL query statement below

-- Method 1: Using CTE




-- Method 2: Using Joins
select t.request_at as `Day`,round(avg(status<>"completed"),2) as `Cancellation Rate` from trips as t
join users as u1 on t.client_id=u1.users_id and u1.banned="No"
join users as u2 on t.driver_id=u2.users_id and u2.banned="No"
where t.request_at between "2013-10-01" and "2013-10-03"
group by `Day`;

