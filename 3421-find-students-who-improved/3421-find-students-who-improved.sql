# Write your MySQL query statement below

-- Method 1: Using Joins
-- with table_1 as (
-- select student_id,subject,min(exam_date) as first_day,max(exam_date) as last_date from scores group by student_id,subject)

-- select t.student_id,t.subject,s.score as first_score,s2.score as latest_score from table_1 as t
-- join scores as s on s.student_id=t.student_id and s.subject=t.subject and s.exam_date=t.first_day
-- join scores as s2 on s2.student_id=t.student_id and s2.subject=t.subject and s2.exam_date=t.last_date
-- where s.score<s2.score order by t.student_id,t.subject;


-- Method 2: Using Window Functions
with table_1 as (
select distinct student_id,subject,
    first_value(score) over(partition by student_id,subject order by exam_date) as first_score,
    last_value(score) over(partition by student_id,subject order by exam_date
                        rows between unbounded preceding and unbounded following) as latest_score from scores)

select * from table_1 where first_score<latest_score order by student_id,subject;