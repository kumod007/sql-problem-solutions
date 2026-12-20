
-- Method 1: Using Distinct + Offset
-- CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
-- BEGIN
--   DECLARE M INT;
--   SET M = N -1;
--   RETURN (
--       # Write your MySQL query statement below.
--       select(select distinct salary from employee order by salary desc limit 1 offset M)
--       );
-- END


-- Method 2: Using Correlated Logic
-- CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
-- BEGIN
--     RETURN (
--         select distinct salary from employee as e1
--         where (select count(distinct salary) from employee as e2
--                 where e2.salary>e1.salary)=N-1
-- );
-- END


-- Method 3: Using Windows Function Logic
CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
    RETURN(
        select distinct salary from (
        select *,dense_rank() over(order by salary desc) as ranking from employee) as table_1
        where ranking=N
);
END