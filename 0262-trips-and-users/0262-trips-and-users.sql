# Write your MySQL query statement below


with main_table as (
    select * from trips where client_id not in (select distinct users_id from users where banned="Yes") and
    driver_id not in (select distinct users_id from users where banned="Yes") and
    request_at between "2013-10-01" and "2013-10-03")

    select request_at as Day,
    round(sum(case when status<>"completed" then 1 else 0 end)/count(*),2) as `Cancellation Rate`
     from main_table group by request_at;
