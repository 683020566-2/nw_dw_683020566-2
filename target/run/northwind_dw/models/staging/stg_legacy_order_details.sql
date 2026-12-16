
  
  create view "northwind_dw"."main_staging"."stg_legacy_order_details__dbt_tmp" as (
    select
    'legacy' as source_system,
    try_cast(id as integer) as order_detail_id,
    try_cast(order_id as integer) as order_id,
    try_cast(product_id as integer) as product_id,
    try_cast(quantity as integer) as quantity,
    try_cast(unit_price as decimal(18, 4)) as unit_price,
    try_cast(discount as decimal(9, 4)) as discount,
    try_cast(status_id as integer) as status_id,
    try_cast(date_allocated as date) as date_allocated,
    try_cast(purchase_order_id as integer) as purchase_order_id,
    try_cast(inventory_id as integer) as inventory_id
from "northwind_raw"."raw"."legacy_order_details"
  );
