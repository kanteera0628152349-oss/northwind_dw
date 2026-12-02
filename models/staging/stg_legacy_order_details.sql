select
    'legacy'                                                        as source_system,
    cast(order_id as varchar) || '-' || cast(product_id as varchar) as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    cast(discount as double)                                        as discount,
    null                                                            as status_id,
    cast(null as date)                                              as date_allocated
from {{ source('raw', 'legacy_order_details') }}