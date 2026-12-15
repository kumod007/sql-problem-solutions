# Write your MySQL query statement below

-- SOlution 1: Self Join
-- select w1.id from weather as w1
-- join weather as w2 on date_add(w1.recorddate, interval -1 day)=w2.recorddate
-- where w1.temperature>w2.temperature;


-- Solution 2: Correleated query
-- select w1.id from weather as w1
-- where w1.temperature > (select w2.temperature from weather as w2 
--                         where date_sub(w1.recorddate, interval 1 day)=w2.recorddate);


-- Solution 3: Using exists
select w1.id from weather as w1
where exists (select 1 from weather as w2 where datediff(w1.recorddate,w2.recorddate)=1 and 
              w1.temperature>w2.temperature);