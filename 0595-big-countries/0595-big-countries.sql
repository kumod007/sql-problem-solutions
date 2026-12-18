# Write your MySQL query statement below


-- Method 1: Using or
-- select name,population,area from world where area>=3000000 or population>=25000000;


-- Method 2: Using Union ALL
select name,population,area from world where area>=3000000
union 
select name,population,area from world where population>=25000000;