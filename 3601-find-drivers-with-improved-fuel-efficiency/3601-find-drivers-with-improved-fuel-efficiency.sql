# Write your MySQL query statement below

-- Method 1: using CTE + Joins 
-- with table_1 as (select driver_id from trips
-- group by driver_id having month(min(trip_date))<=6 and month(max(trip_date))>=6),

-- table_2 as (select driver_id,
-- avg(case when month(trip_date)<=6 then distance_km/fuel_consumed end) as first_half_avg,
-- avg(case when month(trip_date)>6 then distance_km/fuel_consumed end) as second_half_avg
-- from trips where driver_id in (select * from table_1) group by driver_id)

-- select t.driver_id,d.driver_name,round(t.first_half_avg,2) as first_half_avg,round(t.second_half_avg,2) as second_half_avg,
--     round((t.second_half_avg-t.first_half_avg),2) as efficiency_improvement  
--     from table_2 as t join drivers as d on t.driver_id=d.driver_id
--     where t.second_half_avg > t.first_half_avg
--     order by efficiency_improvement desc,driver_name;


-- Method 2: Usings Joins + Case Statments
select t.driver_id, d.driver_name,
    round(avg(case when month(t.trip_date) <= 6 then t.distance_km / t.fuel_consumed end), 2) as first_half_avg,
    round(avg(case when month(t.trip_date) > 6  then t.distance_km / t.fuel_consumed end), 2) as second_half_avg,
    round(avg(case when month(t.trip_date) > 6  then t.distance_km / t.fuel_consumed end)
        - avg(case when month(t.trip_date) <= 6 then t.distance_km / t.fuel_consumed end), 2) as efficiency_improvement
from trips t
join drivers d on t.driver_id = d.driver_id
group by t.driver_id, d.driver_name
having efficiency_improvement > 0
order by efficiency_improvement desc, d.driver_name;