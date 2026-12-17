# Write your MySQL query statement below


(select u.name as results from users as u
join movierating as mr on u.user_id=mr.user_id
group by u.user_id,u.name order by count(*) desc,name asc limit 1)

union all

(select m.title as results from movies as m
join movierating as mr on m.movie_id=mr.movie_id 
where date_format(mr.created_at,"%Y-%m")="2020-02"
group by m.movie_id,m.title order by avg(mr.rating) desc,title asc limit 1)