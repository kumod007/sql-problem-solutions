# Write your MySQL query statement below

-- Method 1: Using Windows Funtion
-- select score,dense_rank() over(order by score desc) as `rank` from scores order by score desc;


-- Method 2: Using Correlated Query
-- select s1.score,
--     (select count(distinct s2.score) from scores as s2 where s2.score>s1.score) + 1 as `rank`
--  from scores as s1 order by s1.score desc;



-- Method 3: 
with table_1 as (
select s1.score,count(distinct s2.score)+1 as `rank` from scores as s1
left join scores as s2 on s2.score>s1.score group by s1.score)

select s.score,t.`rank` from scores as s
join table_1 as t on s.score=t.score order by s.score desc;