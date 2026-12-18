# Write your MySQL query statement below

-- Method 1: Using Joins
-- select p.project_id,round(avg(e.experience_years),2) as average_years 
-- from project as p 
-- join employee as e using (employee_id)
-- group by p.project_id;

-- Method 2: Using Correlated query
-- select p.project_id,round(avg((select e.experience_years from employee as e where p.employee_id=e.employee_id)),2) as average_years
-- from project as p group by p.project_id;

-- Method 3: Using Windows Function

select distinct p.project_id,
round(avg(e.experience_years) over(partition by p.project_id),2) as average_years from project as p
join employee as e on p.employee_id=e.employee_id;