


select t.request_at as `Day`,round(avg(status<>"completed"),2) as `Cancellation Rate` from trips as t
join users as u1 on t.client_id=u1.users_id and u1.banned<>"Yes"
join users as u2 on t.driver_id=u2.users_id and u2.banned<>"Yes"
where t.request_at between "2013-10-01" and "2013-10-03"
group by t.request_at
