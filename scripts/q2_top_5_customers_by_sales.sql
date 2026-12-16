-- Q2: ลูกค้า 5 อันดับแรกตามยอดขาย พร้อมเมืองที่ลูกค้าอยู่
select
    c.customer_id,
    c.customer_name,
    c.city,
    round(sum(f.net_amount), 2) as revenue
from main_warehouse.fact_sales f
join main_warehouse.dim_customer c using (customer_key)
group by c.customer_id, c.customer_name, c.city
order by revenue desc, c.customer_id
limit 5
