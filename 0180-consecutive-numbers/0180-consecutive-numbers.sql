# Write your MySQL query statement below

-- Method 1: Using Joins 
-- select distinct l1.num as ConsecutiveNums from logs as l1
-- join logs as l2 on l2.id>l1.id and l2.num=l1.num
-- join logs as l3 on l3.id>l2.id and l2.num=l3.num
-- where l2.id=l1.id+1 and l3.id=l1.id+2;


select distinct l1.num as ConsecutiveNums from logs as l1
join logs as l2 on l2.num=l1.num
join logs as l3 on l2.num=l3.num
where l2.id=l1.id+1 and l3.id=l1.id+2;
