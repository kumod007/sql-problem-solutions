# Write your MySQL query statement below


select round(sum(tiv_2016),2) as tiv_2016 from insurance as i1
where exists (select 1 from insurance as i2 where i1.pid<>i2.pid and i1.tiv_2015=i2.tiv_2015)
and not exists (select 1 from insurance as i3 where i1.pid<>i3.pid and (i1.lat+i1.lon)=(i3.lat+i3.lon))