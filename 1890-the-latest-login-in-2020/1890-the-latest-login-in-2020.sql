# Write your MySQL query statement below


-- Method 1: Using Where + Group BY
-- select user_id,max(time_stamp) as last_stamp from logins
-- where date_format(time_stamp,"%Y")="2020" group by user_id;


-- Method 2: Using Windows Function
select user_id,time_stamp as last_stamp from (
select user_id,time_stamp,
    row_number() over(partition by user_id order by time_stamp desc) as ranking from logins
having year(time_Stamp)=2020) as table_1 where ranking=1;