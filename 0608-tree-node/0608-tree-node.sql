# Write your MySQL query statement below


-- Method 1: Using Condtitional statments
-- select id,
--     case
--         when p_id is null then "Root"
--         when id in (select distinct(p_id) from tree where p_id is not null) then "Inner"
--         else "Leaf" end as type
--  from tree;


-- Method 2:
select distinct t1.id,
    case when t1.p_id is null then "Root"
         when t2.p_id is null then "Leaf"
         else "Inner" end as type
 from tree as t1
left join tree as t2 on t2.p_id=t1.id;