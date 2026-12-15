# Write your MySQL query statement below


delete t1 
from person as t1
join person as t2 on t1.email=t2.email
where t1.id>t2.id;