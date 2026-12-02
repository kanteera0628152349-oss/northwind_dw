select
    'current'                                                   as source_system,
    id                                                          as order_detail_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    cast(discount as double)                                    as discount,
    status_id,
    cast(strptime(date_allocated, '%m/%d/%Y %H:%M:%S') as date) as date_allocated
from {{ source('raw', 'order_details') }}