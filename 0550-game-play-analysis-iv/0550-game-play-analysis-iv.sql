# Write your MySQL query statement below


#Method 1: Using Self Join
with table_1 as (
    select player_id,min(event_date) as first_day from activity group by player_id)

select round(sum(a.player_id is not null)/count(*),2) as fraction from table_1 as t
left join activity as a on datediff(a.event_date,t.first_day)=1 and a.player_id=t.player_id;



