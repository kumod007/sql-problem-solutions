# Write your MySQL query statement below


-- Method 1: Using Self Join
-- select distinct l1.id as ConsecutiveNums  from logs as l1
-- join logs as l2 on l1.num=l2.num and l2.id=l1.id+1
-- join logs as l3 on l3.num=l1.num and l3.id=l1.id+2;


-- Method 2: Using Windows Function
-- with table_1 as (
-- select *,
-- lead(num,1) over(order by id) as second_num,
-- lead(num,2) over(order by id) as third_num
-- from logs)
-- select distinct num as ConsecutiveNums from table_1
-- where num=second_num and num=third_num;


-- Method 3: Using Dynamic Logic

with table_1 as (
select *, 
cast(id as signed)- cast(row_number() over(partition by num order by id) as signed) as rankk
from logs)

select distinct num as ConsecutiveNums from table_1
group by num,rankk having count(*)>=3;