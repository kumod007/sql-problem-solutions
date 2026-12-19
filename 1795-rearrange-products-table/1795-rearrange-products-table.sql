# Write your MySQL query statement below

-- Method 1: Using Union ALL
-- select product_id,"store1" as store,store1 as price from products where store1 is not null
-- union all
-- select product_id,"store2" as store,store2 as price from products where store2 is not null
-- union all
-- select product_id,"store3" as store,store3 as price from products where store3 is not null;


-- Method 2: Using Cross Join
with table_1 as(select "store1" as store union select "store2" union select "store3")
select product_id,store,
                case 
                    when store="store1" then store1
                    when store="store2" then store2
                    when store="store3" then store3 end as price 
from table_1 cross join products having price is not null;