# Write your MySQL query statement below


-- Method 1: Using Case Statement
-- select case 
--         when (select count(*) from seat)%2=1 and id=(select max(id) from seat) then id
--         when id%2=1 then id+1 else id-1 end as id,
--     student from seat order by id;


-- Method 2: Using Windows Function
select id,
    case when id%2=1 then coalesce(lead(student,1) over(order by id),student)
         else lag(student,1) over(order by id) end as student from seat
