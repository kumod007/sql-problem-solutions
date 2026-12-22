# Write your MySQL query statement below

with table_1 as (
select * from insurance where (lat,lon) in (select lat,lon from insurance group by lat,lon having count(*)=1)),

table_2 as (select distinct t1.pid,t1.tiv_2016 from table_1 as t1 
join insurance as t2 on t1.tiv_2015=t2.tiv_2015 and t1.pid<>t2.pid)
select round(sum(tiv_2016),2) as tiv_2016 from table_2;