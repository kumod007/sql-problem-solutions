# Write your MySQL query statement below

-- Method 1: Using Group By + Select
-- select(select num from mynumbers group by num having count(*)=1 order by num desc limit 1) as num;

-- Method 2: Using Group By + Max
-- select max(num) as num from (select num from mynumbers group by num having count(*)=1) as table_1;

-- Method 3: Using Windows Function
-- select(select num from (select num,count(*) over(partition by num) as cnt from mynumbers) as table_1 
-- where cnt=1 order by num desc limit 1) as num;

-- Method 4: Using Correlated Query
-- select max(num) as num from (
--     select num from mynumbers as m1
--         where (select count(num) from mynumbers as m2 where m2.num=m1.num)=1) as table_1;

-- Method 5: 
select max(m.num) as num from mynumbers as m
where exists (select 1 from (select num from mynumbers group by num having count(*)=1) as t where t.num=m.num)
