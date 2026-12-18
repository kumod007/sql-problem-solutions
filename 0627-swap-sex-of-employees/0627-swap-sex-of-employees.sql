# Write your MySQL query statement below


-- Method 1: Using Case Statement
-- update salary set sex=(case when sex="f" then "m" else "f" end);


-- Method 2: Using IF Statement
update salary set sex=(if(sex="f","m","f"));

