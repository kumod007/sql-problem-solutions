# Write your MySQL query statement below

-- Method 1: Using Correlated Query
-- select round(sum(tiv_2016),2) as tiv_2016 from insurance as i1
-- where exists (select 1 from insurance as i2 where i1.pid<>i2.pid and i1.tiv_2015=i2.tiv_2015)
-- and not exists (select 1 from insurance as i3 where i1.pid<>i3.pid and (i1.lat+i1.lon)=(i3.lat+i3.lon))



select round(sum(tiv_2016),2) as tiv_2016 from insurance
where pid in (select i1.pid from insurance as i1 join insurance as i2 on i1.pid<>i2.pid and i1.tiv_2015=i2.tiv_2015)
and pid not in (select i1.pid from insurance as i1 join insurance as i2 on i1.pid<>i2.pid and i1.lat=i2.lat and i1.lon=i2.lon)