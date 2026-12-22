# Write your MySQL query statement below


with table_1 as (
select employee_id,date_sub(meeting_date,interval weekday(meeting_date) day) as week_start,
       sum(duration_hours)>20 as meeting_heavy from meetings group by employee_id,week_start)

select e.*,c.cnt_heavy as meeting_heavy_weeks from employees as e
join (select employee_id,sum(meeting_heavy) as cnt_heavy from table_1 group by employee_id) as c
on e.employee_id=c.employee_id where c.cnt_heavy>=2
order by meeting_heavy_weeks desc,employee_name;
