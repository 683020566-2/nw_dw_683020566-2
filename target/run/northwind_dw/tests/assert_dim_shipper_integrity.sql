
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  with dim_shipper as (
    select *
    from "northwind_dw"."main_warehouse"."dim_shipper"
),
violations as (
    select
        'shipper_key_not_null' as test_name,
        cast(shipper_key as varchar) as value
    from dim_shipper
    where shipper_key is null

    union all

    select
        'shipper_id_not_null' as test_name,
        cast(shipper_id as varchar) as value
    from dim_shipper
    where shipper_id is null

    union all

    select
        'shipper_key_unique' as test_name,
        cast(shipper_key as varchar) as value
    from dim_shipper
    group by shipper_key
    having count(*) > 1

    union all

    select
        'shipper_id_unique' as test_name,
        cast(shipper_id as varchar) as value
    from dim_shipper
    group by shipper_id
    having count(*) > 1
)

select *
from violations
  
  
      
    ) dbt_internal_test