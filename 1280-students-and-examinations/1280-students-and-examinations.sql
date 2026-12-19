# Write your MySQL query statement below

-- Method 1: Using Joins
-- select s.student_id,s.student_name ,sb.subject_name,count(e.subject_name) as attended_exams from students as s
-- cross join subjects as sb
-- left join Examinations as e on s.student_id=e.student_id  and sb.subject_name=e.subject_name
-- group by s.student_id,s.student_name ,sb.subject_name order by s.student_id,sb.subject_name;


-- Method 2: Using Correlated Subquery
-- select s.student_id,s.student_name,sb.subject_name,
--     (select count(e.subject_name) from examinations as e 
--             where e.student_id=s.student_id and e.subject_name=sb.subject_name) as attended_exams
-- from students as s
-- cross join subjects as sb 
-- order by s.student_id,sb.subject_name;


-- Method 3: Using CTE
with exam_count as (
    select student_id, subject_name, count(*) as cnt from examinations group by student_id, subject_name)
select s.student_id, s.student_name, sb.subject_name,ifnull(ec.cnt, 0) as attended_exams
from students s cross join subjects sb
left join exam_count ec on ec.student_id = s.student_id and ec.subject_name = sb.subject_name
order by s.student_id, sb.subject_name;