# Write your MySQL query statement below
with seasonalaggregates as (
    select 
        case 
            when month (s.sale_date) in (12,1,2) then 'Winter'
            when month (s.sale_date) in (3,4,5) then 'Spring'
            when month (s.sale_date) in (6,7,8) then 'Summer'
            else    'Fall'
        end as season ,
        p.category,
        sum(s.quantity) as total_quantity,
        sum(s.quantity*s.price) as total_revenue
    from sales s 
    join products p on s.product_id=p.product_id
    group by season,p.category
),
 RankedSeasons as (
    select  season , category,total_quantity,
    total_revenue,
    ROW_NUMBER() OVER (
            PARTITION BY season 
            ORDER BY total_quantity DESC, total_revenue DESC, category ASC
        ) AS rnk
    from seasonalaggregates
)
SELECT 
    season,
    category,
    total_quantity,
    total_revenue
FROM RankedSeasons
WHERE rnk = 1
ORDER BY season ASC;