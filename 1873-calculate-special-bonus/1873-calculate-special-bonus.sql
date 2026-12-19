# Write your MySQL query statement below


-- Method 1: Using Case Statments
-- select employee_id,
-- case when employee_id%2!=0 and name not like "M%" then salary else 0 end as bonus
-- from employees order by employee_id;


-- Method 2: Using IF Statements
-- select employee_id,if(employee_id%2!=0 and name not like "M%",salary,0) as bonus
-- from employees order by employee_id;


-- Method 3: Without Conditioanl Statemetns
select employee_id, salary*(employee_id%2=1 and name not like "M%") as bonus from employees order by employee_id;