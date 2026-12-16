select
    d.year,
    d.month,
    d.month_name,
    p.category,
    round(sum(f.net_amount), 2) as revenue
from warehouse.fact_sales as f
inner join warehouse.dim_date as d
    on f.order_date_key = d.date_key
inner join warehouse.dim_product as p
    on f.product_key = p.product_key
group by
    d.year,
    d.month,
    d.month_name,
    p.category
order by
    d.year,
    d.month,
    p.category
