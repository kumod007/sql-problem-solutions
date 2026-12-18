# Write your MySQL query statement below

-- Method 1: Using Group By + Select
-- select(select num from mynumbers group by num having count(*)=1 order by num desc limit 1) as num;


-- Method 2: Using Group By + Max
select max(num) as num from (select num from mynumbers group by num having count(*)=1) as table_1;

-- Method 2: Using Windows Function
-- select(select num from (select num,count(*) over(partition by num) as cnt from mynumbers) as table_1 
-- where cnt=1 order by num desc limit 1) as num;