# Write your MySQL query statement below


-- Method 1: Using Where + Group BY
-- select user_id,max(time_stamp) as last_stamp from logins
-- where date_format(time_stamp,"%Y")="2020" group by user_id;


-- Method 2: Using Windows Function
-- select user_id,time_stamp as last_stamp from (
-- select user_id,time_stamp,
--     row_number() over(partition by user_id order by time_stamp desc) as ranking from logins
-- where year(time_Stamp)=2020) as table_1 where ranking=1;



-- Method 3: Using Correlated Query
select user_id,time_stamp  as last_stamp from logins as l1
where time_stamp = (select time_stamp from logins as l2 where l1.user_id=l2.user_id and year(l2.time_stamp)=2020 order by time_stamp desc limit 1)