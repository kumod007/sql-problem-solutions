# Write your MySQL query statement below


-- Method 1: Using CTE + Group By
-- with table_1 as ( select user_id from useractivity 
-- group by user_id having sum(activity_type="free_trial")>0 and sum(activity_type="paid")>0)

-- select user_id,
--     round(avg(case when activity_type="free_trial" then activity_duration end),2) as trial_avg_duration,
--     round(avg(case when activity_type="paid" then activity_duration end),2) as paid_avg_duration
--  from useractivity where user_id in (select * from table_1) group by user_id order by user_id;


-- Method 2: Using Joins
with table_1 as (
select user_id,round(avg(activity_duration),2) as trial_avg_duration from useractivity 
where activity_type="free_trial" group by user_id),

table_2 as (
select user_id,round(avg(activity_duration),2) as paid_avg_duration from useractivity 
where activity_type="paid" group by user_id)


select t1.user_id,t1.trial_avg_duration,t2.paid_avg_duration
from table_1 as t1 join table_2 as t2 on t1.user_id=t2.user_id order by t1.user_id;
