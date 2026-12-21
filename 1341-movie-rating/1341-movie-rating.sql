# Write your MySQL query statement below

-- Method 1: Using Joins + Union
(select name as results from users as u 
join (select user_id,count(*) as cnt from movierating group by user_id) as c
on u.user_id=c.user_id order by cnt desc,name limit 1)
union all
(select title from movies as m
join (select movie_id,avg(rating) as rating from movierating 
            where date_format(created_at,"%Y-%m")="2020-02" group by movie_id) as c
on m.movie_id=c.movie_id order by rating desc,title limit 1)