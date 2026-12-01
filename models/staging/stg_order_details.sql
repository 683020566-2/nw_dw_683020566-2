select
    'current' as source_system,
    id as order_id,
    employee_id,
    customer_id,
    parse_date('%m/%d/%Y', order_date) as order_date,
    parse_date('%m/%d/%Y', shipped_date) as shipped_date,
    parse_date('%m/%d/%Y', paid_date) as paid_date,
        
    shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    ship_zip_postal_code,
    ship_country_region,
    shipping_fee,
    taxes,
    payment_type,
    notes,
    tax_rate,
    tax_status_id,
    status_id as order_status_id

from {{ source('raw', 'order_details') }}
