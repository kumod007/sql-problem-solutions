# Write your MySQL query statement below


-- Method 1: Using Case Statement
-- select 
--     case 
--         when id%2=1 and id=(select max(id) from seat) then id 
--         when id%2=1 then id+1
--         when id%2=0 then id-1 else null end as id,student 
-- from seat order by id;


-- Method 2:
select id,
case
        when id%2=1 then coalesce(lead(student) over(order by id),student)
        else lag(student) over(order by id) end as student
from seat;