# Write your MySQL query statement below

with table_1 as (select distinct pp.*,p.category from ProductPurchases  as pp join  ProductInfo  as p on pp.product_id =p.product_id )

select t1.category as category1,t2.category as category2,count(distinct t2.user_id) as customer_count from table_1 as t1
join table_1 as t2 on t1.user_id=t2.user_id and t1.category<t2.category
group by t1.category,t2.category having customer_count>=3
order by customer_count desc,category1,category2;
