
  
  create view "northwind_dw"."main_staging"."stg_products__dbt_tmp" as (
    select
    id as product_id,
    product_code,
    product_name,
    description,
    standard_cost,
    list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    minimum_reorder_quantity,
    
    cast(split_part(cast(supplier_ids as string), ';', 1) as int64) as supplier_id,
    cast(discontinued as boolean) as discontinued,
    case 
        when category = 'Dairy \dl_northwind`.`products' then 'Dairy products'
        else category 
    end as category

from "northwind_raw"."raw"."products"
  );
