# Write your MySQL query statement below


-- Method 1: Using Like
-- select * from patients where conditions like "DIAB1%" or conditions like "% DIAB1%";


-- Method 2: Using Rexexp
select * from patients where conditions regexp '(^| )DIAB1';