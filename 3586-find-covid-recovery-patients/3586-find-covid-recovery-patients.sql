# Write your MySQL query statement below
 
-- Method 1: Using CTE + Joins + Group By
with table_1 as (
select c1.patient_id,c1.test_date as pos_date,c2.test_date as neg_date  from covid_tests as c1
join covid_tests as c2 on c1.patient_id=c2.patient_id and c1.test_date<c2.test_date
where c1.result="Positive" and c2.result="Negative")

select p.*,datediff(t.neg_date,t.pos_date) as recovery_time from patients as p
join (select * from table_1 where (patient_id,pos_date,neg_date) in (
            select patient_id,min(pos_date),min(neg_date) from table_1 group by patient_id)) as t
on p.patient_id=t.patient_id order by recovery_time,patient_name;