# Write your MySQL query statement below

-- Method 1: Using Joins + Union ALL
-- (select name as results from users as u 
-- join (select user_id,count(*) as cnt from movierating group by user_id) as c
-- on u.user_id=c.user_id order by cnt desc,name limit 1)
-- union all
-- (select title from movies as m
-- join (select movie_id,avg(rating) as rating from movierating 
--             where date_format(created_at,"%Y-%m")="2020-02" group by movie_id) as c
-- on m.movie_id=c.movie_id order by rating desc,title limit 1)



-- Method 2: Using Windows Function
(select name as results from users where user_id in (select user_id from (
select user_id,rank()over(order by count(*) desc) as ranking from movierating group by user_id) as table_1 where ranking=1) order by name limit 1)
union all
(select title as results from movies where movie_id in (select movie_id from (
select movie_id,rank()over(order by avg(rating) desc) as ranking from movierating
where created_at >= '2020-02-01' and created_at < '2020-03-01' group by movie_id) as table_1 where ranking=1) order by title limit 1)
