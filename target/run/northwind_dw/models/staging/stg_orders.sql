
  
  create view "northwind_dw"."main_staging"."stg_orders__dbt_tmp" as (
    select
    'current' as source_system,
    try_cast(id as integer) as order_id,
    try_cast(employee_id as integer) as employee_id,
    try_cast(customer_id as integer) as customer_id,
    coalesce(
        try_cast(order_date as date),
        cast(try_strptime(cast(order_date as varchar), '%m/%d/%Y %H:%M:%S') as date)
    ) as order_date,
    coalesce(
        try_cast(shipped_date as date),
        cast(try_strptime(cast(shipped_date as varchar), '%m/%d/%Y %H:%M:%S') as date)
    ) as shipped_date,
    try_cast(shipper_id as integer) as shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    ship_zip_postal_code,
    ship_country_region,
    try_cast(shipping_fee as decimal(18, 2)) as shipping_fee,
    try_cast(taxes as decimal(18, 2)) as taxes,
    payment_type,
    coalesce(
        try_cast(paid_date as date),
        cast(try_strptime(cast(paid_date as varchar), '%m/%d/%Y %H:%M:%S') as date)
    ) as paid_date,
    notes,
    try_cast(tax_rate as decimal(9, 4)) as tax_rate,
    try_cast(tax_status_id as integer) as tax_status_id,
    try_cast(status_id as integer) as order_status_id
from "northwind_raw"."raw"."orders"
  );
