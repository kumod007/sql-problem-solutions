# Write your MySQL query statement below

-- Method 1: Using Where Logic
-- select distinct author_id  as id from views where author_id = viewer_id order by id;


-- Method 2: Using Correlated Query
-- select distinct v1.author_id as id from views as v1 where exists(
--     select 1 from views as v2 where v1.author_id=v2.viewer_id and v1.article_id=v2.article_id) order by id;


-- Method 3: Using Self Join
-- select  distinct v1.author_id as id from views as v1 
-- join views as v2 on v1.article_id=v2.article_id and v1.author_id=v2.viewer_id order by id;


-- Method 4: Using In Operator
select distinct author_id as id from views 
where (article_id,author_id) in (select article_id,viewer_id from views) order by id;