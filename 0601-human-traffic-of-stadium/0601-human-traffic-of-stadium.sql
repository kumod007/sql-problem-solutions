# Write your MySQL query statement below


-- Method 1: using Windows Function Logic 1
-- with table_1 as (select *,id - row_number() over(order by id) as diff from stadium where people>=100)
-- select id,visit_date,people from table_1 
-- where diff in (select diff from table_1 group by diff having count(*)>=3) order by visit_date;


-- Method 2: using windows Function Logic 2
-- with table_1 as (select *,
--     lag(id,1) over(order by id) as prev_1,
--     lag(id,2) over(order by id) as prev_2,
--     lead(id,1) over(order by id) as next_1,
--     lead(id,2) over(order by id) as next_2 from stadium where people>=100)
-- select id,visit_date,people from table_1 
-- where (id-prev_1=1 and prev_1-prev_2=1) or 
--       (id-prev_1=1 and next_1-id=1) or
--       (next_1-id=1 and next_2-next_1=1) order by visit_date;


-- Method 3: Using Self Joins
-- with table_1 as(select s1.id as id1,s2.id as id2,s3.id as id3 from stadium as s1
-- join stadium as s2 on s2.id-s1.id=1 and s2.people>=100
-- join stadium as s3 on s3.id-s2.id=1 and s3.people>=100 where s1.people>=100)
-- select * from stadium where id in (
--     select id1 from table_1 union select id2 from table_1 union select id3 from table_1)


-- Method 4: Using Cross Joins
select distinct s1.* from stadium as s1, stadium as s2, stadium as s3
where s1.people>=100 and s2.people>=100 and s3.people>=100 and
((s2.id-s1.id=1 and s3.id-s2.id=1) or (s1.id-s2.id=1 and s3.id-s1.id=1) or (s1.id-s2.id=1 and s1.id-s3.id=2))
order by visit_date;

