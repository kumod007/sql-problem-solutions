# Write your MySQL query statement below


-- Method 1: Using Case Statement
-- update salary set sex=(case when sex="f" then "m" else "f" end);


-- Method 2: Using IF Statement
-- update salary set sex=(if(sex="f","m","f"));

-- Method 3: Using without Conditional Statemetns
update salary
set sex = char(ascii("m")+ascii("f")-ascii(sex));