# Write your MySQL query statement below

-- Method 1: Using Where
select * from cinema where description<>"boring" and id%2=1 order by rating desc;

