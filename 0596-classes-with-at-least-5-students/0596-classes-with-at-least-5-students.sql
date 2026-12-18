# Write your MySQL query statement below

-- Method 1: Using Group By
select class from courses group by class having count(*)>=5;


-- Method 2: 