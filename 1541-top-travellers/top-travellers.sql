# Write your MySQL query statement below
SELECT u.name,COALESCE(SUM(r.distance), 0)as travelled_distance
from Users u
left join Rides  r on  u.id=r.user_id
group by user_id
ORDER BY travelled_distance DESC, name ASC;