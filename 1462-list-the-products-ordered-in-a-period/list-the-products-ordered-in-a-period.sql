# Write your MySQL query statement below
select p.product_name,t.unit
from (select
product_id,sum(unit) AS unit 
from Orders
where order_date>='2020-02-01'
and order_date<'2020-03-01'
group by product_id
having unit>=100) t  
left join Products p 
on t.product_id =p.product_id
order by t.unit
