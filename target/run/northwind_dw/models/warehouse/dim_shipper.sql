
    

    create  table
      "northwind_dw"."main_warehouse"."dim_shipper__dbt_tmp"
  
    
    as (
      with known_shippers as (
    select
        row_number() over (order by shipper_id) as shipper_key,
        shipper_id,
        shipper_company,
        address,
        city,
        state_province,
        zip_postal_code,
        country_region
    from "northwind_dw"."main_staging"."stg_shippers"
)

select
    shipper_key,
    shipper_id,
    shipper_company,
    address,
    city,
    state_province,
    zip_postal_code,
    country_region,
    current_timestamp as insertion_timestamp
from known_shippers

union all

select
    0 as shipper_key,
    0 as shipper_id,
    'Unknown' as shipper_company,
    cast(null as varchar) as address,
    cast(null as varchar) as city,
    cast(null as varchar) as state_province,
    cast(null as varchar) as zip_postal_code,
    cast(null as varchar) as country_region,
    current_timestamp as insertion_timestamp
    );
    
  