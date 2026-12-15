# Write your MySQL query statement below


select m.name from employee as e
join employee as m on e.managerid=m.id
group by m.id,m.name having count(distinct e.id)>=5;