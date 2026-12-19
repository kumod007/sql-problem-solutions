# Write your MySQL query statement below

-- Method 1: Using Self Join
-- select a1.machine_id,round(sum(a2.timestamp-a1.timestamp)/count(*),3) as processing_time from activity as a1
-- join activity as a2 on a1.machine_id=a2.machine_id and a1.process_id=a2.process_id
-- where a1.activity_type="start" and a2.activity_type="end"
-- group by a1.machine_id


-- Method 2:

select machine_id,
round(sum(case when activity_type="end" then timestamp else -timestamp end)/count(distinct process_id),3) as processing_time from activity group by machine_id;
