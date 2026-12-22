# Write your MySQL query statement below
 
-- Method 1: Using CTE + Joins + Group By
-- with table_1 as (
-- select c1.patient_id,c1.test_date as pos_date,c2.test_date as neg_date  from covid_tests as c1
-- join covid_tests as c2 on c1.patient_id=c2.patient_id and c1.test_date<c2.test_date
-- where c1.result="Positive" and c2.result="Negative")

-- select p.*,datediff(t.neg_date,t.pos_date) as recovery_time from patients as p
-- join (select patient_id,min(pos_date)as pos_date,min(neg_date)as neg_date from table_1 group by patient_id) as t
-- on p.patient_id=t.patient_id order by recovery_time,patient_name;


-- Method 2: Using Windows Function
with table_1 as (select *,
    row_number() over(partition by patient_id order by case when result="Positive" then 0 else 1 end,test_date) as ranking,
    min(case when result="Negative" then test_date end) over(partition by patient_id order by test_date
    rows between 1 following  and unbounded following) as neg_date from covid_tests)

select p.*,datediff(t.neg_date,t.test_date) as recovery_time from patients as p
join (select patient_id,test_date,neg_date from table_1 where ranking=1 and neg_date is not null and result="positive") as t
on p.patient_id=t.patient_id order by recovery_time,patient_name;