# Write your MySQL query statement below

-- Method 1:
select email from person
group by email having count(*)>1