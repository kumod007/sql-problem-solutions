# Write your MySQL query statement below


#Method 1: Using Self Join
-- with table_1 as (
--     select player_id,min(event_date) as first_day from activity group by player_id)
-- select round(sum(a.player_id is not null)/count(*),2) as fraction from table_1 as t
-- left join activity as a on datediff(a.event_date,t.first_day)=1 and a.player_id=t.player_id;


-- Method 2: Using Windows Function
-- with table_1 as (select *,
--     row_number() over(partition by player_id order by event_date) as ranking,
--     lead(event_date,1) over(partition by player_id order by event_Date) as next_date 
--     from activity)
-- select round(count(*)/(select count(distinct player_id) from activity),2) as fraction
-- from table_1 where ranking=1 and datediff(next_date,event_date)=1;


-- Method 3: Using Correlated Query
select round(count(*)/(select count(distinct player_id) from activity),2) as fraction
from activity as a1
where exists (select 1 from activity as a2 where a1.player_id=a2.player_id 
                and datediff(a1.event_date,a2.event_date)=1)
and (a1.player_id,a1.event_date) in (select player_id,date_add(min(event_date),interval 1 day) from activity group by player_id);
