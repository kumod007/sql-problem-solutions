# Write your MySQL query statement below

-- Method 1: Using Group By + Where Logic
-- select activity_date  as day,count(distinct user_id) as active_users from activity
-- where activity_date>date_sub("2019-07-27",interval 30 day) and activity_date<="2019-07-27"
-- group by activity_date  having active_users>0;


-- Method 2:
select activity_date  as day,count(distinct user_id) as active_users from activity
where datediff("2019-07-27",activity_date) between 0 and 29
group by activity_date  having active_users>0;