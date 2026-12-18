# Write your MySQL query statement below

-- Method 1: Using Self Join
select w1.id as Id from weather as w1
left join weather as w2 on date_add(w2.recorddate,interval 1 day)=w1.recorddate
where w1.temperature>w2.temperature;