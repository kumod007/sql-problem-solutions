# Write your MySQL query statement below

-- Method 1: Using Group By + Where
-- select round(sum(tiv_2016),2) as tiv_2016 from insurance 
-- where tiv_2015 in (select tiv_2015 from insurance group by tiv_2015 having count(*)>1)
-- and (lat,lon) in (select lat,lon from insurance group by lat,lon having count(*)=1)


-- Method 2: Using Joins
select round(sum(tiv_2016),2) as tiv_2016 from (
select distinct i1.pid,i1.tiv_2016 from insurance as i1
join insurance as i2 on i1.tiv_2015=i2.tiv_2015 and i1.pid<>i2.pid
left join insurance as i3 on i1.lat=i3.lat and i1.lon=i3.lon and i1.pid<>i3.pid
where i3.pid is null) as table_1;