# Write your MySQL query statement below



with table_1 as ( select user_id from useractivity 
group by user_id having group_concat(distinct activity_type separator ",") like "%paid%" 
and group_concat(distinct activity_type separator ",") like "%free_trial%")

select user_id,
    round(avg(case when activity_type="free_trial" then activity_duration end),2) as trial_avg_duration,
    round(avg(case when activity_type="paid" then activity_duration end),2) as paid_avg_duration
 from useractivity where user_id in (select * from table_1) group by user_id order by user_id;
