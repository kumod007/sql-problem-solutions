# Write your MySQL query statement below

-- Method 1: Using Group By
-- select player_id,min(event_date) as first_login from activity group by player_id;


-- Method 2: Using WIndows Function
-- select player_id,event_date as first_login from (
-- select *,row_number() over(partition by player_id order by event_date)as ranking from activity) as table_1
-- where ranking=1;


-- Method 3: Using Correlated Query
-- select a1.player_id,a1.event_date as first_login from activity as a1
-- where a1.event_date=(select min(a2.event_date) from activity as a2 where a1.player_id=a2.player_id);


-- Method 4: Using Joins
select a1.player_id,a1.event_date as first_login from activity as a1
left join activity as a2 on a2.event_date<a1.event_date and a1.player_id=a2.player_id
where a2.player_id is null;

