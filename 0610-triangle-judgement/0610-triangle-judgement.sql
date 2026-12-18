# Write your MySQL query statement below

-- Method 1: Using Case Statements
-- select *, case when x+y>z and y+z>x and x+z>y then "Yes" else "No" end as triangle from triangle;

-- Method 2: Using IF Statements
-- select *,if(x+y>z and y+z>x and x+z>y,"Yes","No") as triangle from triangle;

-- Method 3: Using IF with different condition
select *,if(x+y+z>2*greatest(x,y,z),"Yes","No") as triangle from triangle;