# Write your MySQL query statement below
SELECT v.customer_id, COUNT(v.visit_id) AS count_no_trans
from Visits v
left join Transactions t
on v.visit_id=t.visit_id
where t.amount is NULL
group by v.customer_id
