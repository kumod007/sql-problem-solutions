# Write your MySQL query statement below

-- Method 1: Using Self Join
-- select e.name as Employee from employee as e
-- join employee as m on e.managerid=m.id and e.salary>m.salary;



-- Method 2: Using Correlated Subquery
-- select e.name as Employee from employee as e
-- where e.salary>(select m.salary from employee as m where e.managerid=m.id);


-- Method 3: Using Correlated Subquery + Exists
-- select e.name as Employee from employee as e
-- where exists (select m.salary from employee as m where e.managerid=m.id and e.salary>m.salary);

-- Method 4: Using Correlated Query + Any
-- select e.name as Employee from employee as e
-- where e.salary>any(select m.salary from employee as m where e.managerid=m.id);


-- Method 5: Using Correlated Query + In
select e.name as Employee from employee as e
where e.managerid in (select m.id from employee as m where e.managerid=m.id and m.salary<e.salary);
