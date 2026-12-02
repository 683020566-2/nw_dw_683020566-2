select
    'legacy'                                                    as source_system,
    id                                                          as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    cast(discount as double)                                    as discount,
    status_id                                                   as order_detail_status_id,
    cast(strptime(date_allocated, '%m/%d/%Y %H:%M:%S') as date) as date_allocated
from {{ source('raw', 'legacy_order_details') }}
    