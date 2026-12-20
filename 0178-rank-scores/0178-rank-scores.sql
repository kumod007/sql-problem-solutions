# Write your MySQL query statement below

-- Method 1: Using Windows Funtion
-- select score,dense_rank() over(order by score desc) as `rank` from scores order by score desc;


-- Method 2: Using Joins

select s1.score,
    (select count(distinct s2.score) from scores as s2
        where s2.score>s1.score) + 1 as `rank`
 from scores as s1 order by s1.score desc;
