# Write your MySQL query statement below

-- Method 1: Using Self Join
-- select w1.id as Id from weather as w1
-- left join weather as w2 on date_add(w2.recorddate,interval 1 day)=w1.recorddate
-- where w1.temperature>w2.temperature;


-- Method 2: Using Windows Function
-- select id as Id from (
--     select *,
--     lag(recorddate) over(order by recorddate) as next_day,
--     lag(temperature) over(order by recorddate) as next_day_temp from weather) as table_1
-- where datediff(recorddate,next_day)=1 and temperature>next_day_temp


-- Method 3: Using Correlated Query + Exists
-- select w1.id as Id from weather as w1
-- where exists (select 1 from weather as w2 where w1.recorddate=date_add(w2.recorddate,interval 1 day) and w1.temperature>w2.temperature);


-- Method 4: Using Correlated Query + Where
select w1.id as ID from weather as w1
where w1.temperature>(select w2.temperature from weather as w2 where datediff(w1.recorddate,w2.recorddate)=1)