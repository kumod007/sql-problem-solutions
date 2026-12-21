# Write your MySQL query statement below

-- Method 1: Using CTE + Windows Function + Joins 
-- with table_1 as (
-- select p.*,e.name,
-- row_number() over(partition by employee_id order by review_date desc) as ranking from performance_reviews as p
-- join employees as e on p.employee_id=e.employee_id),
-- table_2 as (select employee_id,name,review_date,rating from table_1 as t1 where ranking<=3)
-- select t1.employee_id,t1.name,(t3.rating-t1.rating) as improvement_score from table_2 as t1
-- join table_2 as t2 on t1.employee_id=t2.employee_id and t1.review_date<t2.review_date
-- join table_2 as t3 on t1.employee_id=t3.employee_id and t2.review_date<t3.review_date
-- where t1.rating<t2.rating and t2.rating<t3.rating order by improvement_score desc,name;


-- Method 2: Using CTE + Windows Function
-- with table_1 as (
-- select p.*,e.name,
-- row_number() over(partition by employee_id order by review_date desc) as ranking from performance_reviews as p
-- join employees as e on p.employee_id=e.employee_id),

-- table_2 as (select employee_id,name,rating,
-- lead(rating,1) over(partition by employee_id order by review_date) as second_rating,
-- lead(rating,2) over(partition by employee_id order by review_date) as third_rating
-- from table_1 where ranking<=3)

-- select employee_id,name,(third_rating-rating) as improvement_score
-- from table_2 where rating<second_rating and second_rating<third_rating
-- order by improvement_score desc,name;

-- Method 3: Using CTE + Correlated Query + Joins
-- with table_1 as (
-- select t.*,e.name from (select * from performance_reviews as p1
-- where (select count(*) from performance_reviews as p2 where p1.employee_id=p2.employee_id
--             and p2.review_date>p1.review_date)<=2) as t
-- join employees as e on t.employee_id=e.employee_id)
 
-- select t1.employee_id,t1.name,(t3.rating-t1.rating) as improvement_score from table_1 as t1
-- join table_1 as t2 on t1.employee_id=t2.employee_id and t1.review_date<t2.review_date
-- join table_1 as t3 on t1.employee_id=t3.employee_id and t2.review_date<t3.review_date
-- where t1.rating<t2.rating and t2.rating<t3.rating order by improvement_score desc,name;


-- Method 4: Using CTE + Joins
with table_1 as (
select t.*,e.name from (
select p1.review_id,p1.employee_id,p1.review_date,p1.rating from performance_reviews as p1
left join performance_reviews  as p2 on p1.employee_id=p2.employee_id and p2.review_date>p1.review_date
group by p1.review_id,p1.employee_id,p1.review_date,p1.rating having count(p2.review_id)<=2) as t
join employees as e on t.employee_id=e.employee_id)

select t1.employee_id,t1.name,(t3.rating-t1.rating) as improvement_score from table_1 as t1
join table_1 as t2 on t1.employee_id=t2.employee_id and t1.review_date<t2.review_date
join table_1 as t3 on t1.employee_id=t3.employee_id and t2.review_date<t3.review_date
where t1.rating<t2.rating and t2.rating<t3.rating order by improvement_score desc,name;
