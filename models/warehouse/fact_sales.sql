 n with all_orders as (
    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        paid_date,
        shipper_id,
        order_status_id
    from {{ ref('stg_orders') }}
    union all
    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        paid_date,
        shipper_id,
        order_status_id
    from {{ ref('stg_legacy_orders') }}
),
all_order_details as (
    select * from {{ ref('stg_order_details') }}
    union all
    select * from {{ ref('stg_legacy_order_details') }}
)

select
    o.source_system,
    o.order_id,
    od.order_detail_id,
    d.date_key as order_date_key,
    c.customer_key,
    e.employee_key,
    p.product_key,
    coalesce(s.shipper_key, 0) as shipper_key,
    od.quantity,
    od.unit_price,
    od.discount,
    cast(
        od.quantity * od.unit_price * (1 - od.discount)
        as decimal(18, 4)
    ) as net_amount,
    od.status_id,
    o.order_status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from all_order_details as od
inner join all_orders as o
    on od.source_system = o.source_system
    and od.order_id = o.order_id
inner join {{ ref('dim_date') }} as d
    on o.order_date = d.date_day
inner join {{ ref('dim_customer') }} as c
    on o.customer_id = c.customer_id
inner join {{ ref('dim_employee') }} as e
    on o.employee_id = e.employee_id
inner join {{ ref('dim_product') }} as p
    on od.product_id = p.product_id
left join {{ ref('dim_shipper') }} as s
    on coalesce(o.shipper_id, 0) = s.shipper_id
