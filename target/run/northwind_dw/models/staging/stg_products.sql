
  
  create view "northwind_dw"."main_staging"."stg_products__dbt_tmp" as (
    select
    try_cast(id as integer) as product_id,
    product_code,
    product_name,
    description,
    try_cast(standard_cost as decimal(18, 4)) as standard_cost,
    try_cast(list_price as decimal(18, 4)) as list_price,
    try_cast(reorder_level as integer) as reorder_level,
    try_cast(target_level as integer) as target_level,
    quantity_per_unit,
    try_cast(discontinued as boolean) as discontinued,
    try_cast(minimum_reorder_quantity as integer) as minimum_reorder_quantity,
    case
        when lower(category) like 'dairy %products%' then 'Dairy products'
        else category
    end as category,
    try_cast(
        nullif(split_part(cast(supplier_ids as varchar), ';', 1), '')
        as integer
    ) as supplier_id
from "northwind_raw"."raw"."products"
  );
