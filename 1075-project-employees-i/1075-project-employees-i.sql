# Write your MySQL query statement below


-- Method 1: Using Joins
select p.project_id,round(avg(e.experience_years),2) as average_years from project as p
join employee as e using (employee_id)
group by p.project_id;