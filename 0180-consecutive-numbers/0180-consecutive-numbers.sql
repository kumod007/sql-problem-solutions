# Write your MySQL query statement below

-- Method 1: Using Joins 
-- select distinct l1.num as ConsecutiveNums from logs as l1
-- join logs as l2 on l2.num=l1.num
-- join logs as l3 on l2.num=l3.num
-- where l2.id=l1.id+1 and l3.id=l1.id+2;


-- Method 2: Using Correlated Query
-- select distinct l1.num as ConsecutiveNums from logs as l1
-- where (select count(*) from logs as l2 
--         where l2.num=l1.num and (l2.id-l1.id=1 or l2.id-l1.id=2))>=2;


-- Method 3: Using Windows Function
select distinct num as ConsecutiveNums from (
select *, id - row_number() over(partition by num order by id) as ranking from logs) as table_1
group by num,ranking having count(*)>=3;
