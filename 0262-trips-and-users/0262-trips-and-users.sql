# Write your MySQL query statement below


-- Method 1: Using Joins + Group By + Condiitons
-- select t.request_at as `Day`,round(avg(status<>"completed"),2) as `Cancellation Rate` from trips as t
-- join users as u1 on t.client_id=u1.users_id and u1.banned="No"
-- join users as u2 on t.driver_id=u2.users_id and u2.banned="No"
-- where t.request_at between "2013-10-01" and "2013-10-03"
-- group by `Day`;


-- Method 2: Using Where + Group By
-- select request_at as `Day`,round(avg(status<>"completed"),2) as `Cancellation Rate` from trips
-- where client_id not in (select users_id from users where banned="Yes") and
--       driver_id not in (select users_id from users where banned="Yes") and
--       request_at between "2013-10-01" and "2013-10-03" group by `Day`;



-- Method 3: Using Correlated Query
select t.request_at as `Day`, round(avg(t.status <> 'completed'), 2) as `Cancellation Rate` from trips t
where t.request_at between '2013-10-01' and '2013-10-03'and not exists (
    select 1 from users u where u.users_id in (t.client_id, t.driver_id) and u.banned = 'Yes')
group by t.request_at;
