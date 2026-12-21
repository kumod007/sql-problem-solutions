# Write your MySQL query statement below

with table_1 as (
select student_id,subject,min(exam_date) as first_day,max(exam_date) as last_date from scores group by student_id,subject)

select t.student_id,t.subject,s.score as first_score,s2.score as latest_score from table_1 as t
join scores as s on s.student_id=t.student_id and s.subject=t.subject and s.exam_date=t.first_day
join scores as s2 on s2.student_id=t.student_id and s2.subject=t.subject and s2.exam_date=t.last_date
where s.score<s2.score order by t.student_id,t.subject;