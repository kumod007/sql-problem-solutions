# Write your MySQL query statement below

-- Method 1: Using CTE + Where + String Functions
-- with table_1 as (select log_id,ip,
--     char_length(ip)-char_length(replace(ip,".","")) as dot_count,
--     substring_index(ip,".",1) as a,
--     substring_index(substring_index(ip,".",2),".",-1) as b,
--     substring_index(substring_index(ip,".",3),".",-1) as c,
--     substring_index(substring_index(ip,".",4),".",-1) as d from logs)

-- select ip,count(*) as invalid_count from table_1
-- where dot_count<>3 or a regexp "^0[0-9]" or b regexp "^0[0-9]" or c regexp "^0[0-9]" or d regexp "^0[0-9]"
-- or cast(a as unsigned)>255 or cast(b as unsigned)>255 or cast(c as unsigned)>255 or cast(d as unsigned)>255
-- group by ip order by invalid_count desc,ip desc;


-- Method 2: Using Recursive CTE Concept
with recursive ip_split as (
    select log_id,ip,substring_index(ip,".",1) as part,
            substring(ip,char_length(substring_index(ip,".",1))+2) as rest_part from logs
    union all
    select log_id,ip,substring_index(rest_part,".",1) as part,
            substring(rest_part,char_length(substring_index(rest_part,".",1))+2) as rest_part
    from ip_split where rest_part<>""),
bad_ip_table as (select log_id,ip from ip_split
group by log_id,ip having count(*)<>4 or sum(part regexp "^0[0-9]")>0 or sum(cast(part as unsigned)>255)>0)

select ip,count(*) as invalid_count from bad_ip_table group by ip order by invalid_count desc,ip desc;