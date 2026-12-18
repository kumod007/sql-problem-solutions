# Write your MySQL query statement below


-- Method 1: Using Left Join
-- select p.firstname,p.lastname,a.city,a.state from person as p
-- left join address as a on p.personid=a.personid



-- Method 2: Using Correlated Subquery
-- select p.firstname,p.lastname,
--     (select a.city from address as a where p.personid=a.personid) as city,
--     (select a.state from address as a where p.personid=a.personid) as state
-- from person as p;


-- Method 3: Using Inner Join + Not In
-- select  p.firstname,p.lastname,a.city,a.state from person as p
-- join address as a on a.personid=p.personid
-- union all
-- select firstname,lastname,null as city,null as state from person 
-- where personid not in (select distinct personid from address);


-- Method 4: Inner Join + Not Exists
select  p.firstname,p.lastname,a.city,a.state from person as p
join address as a on a.personid=p.personid
union all
select firstname,lastname,null as city,null as state from person as p 
where not exists (select 1 from address as a where a.personid=p.personid);
