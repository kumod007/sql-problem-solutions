# Write your MySQL query statement below

delete c1
from person as c1
join person as c2
on c1.email=c2.email and c1.id>c2.id;