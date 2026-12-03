with order_details as (
    select * from {{ ref('stg_order_details') }}
    union all
    select * from {{ ref('stg_legacy_order_details') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
    union all
    select * from {{ ref('stg_legacy_orders') }}
)

select
    cast(strftime(o.order_date, '%Y%m%d') as integer) as order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    coalesce(ds.shipper_key, 0) as shipper_key,
    od.source_system,
    od.order_id,
    od.quantity,
    od.unit_price,
    od.discount,
    od.quantity * od.unit_price * (1 - od.discount) as net_amount,
    od.status_id,
    od.date_allocated,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from order_details od
inner join orders o
    on od.order_id = o.order_id
    and od.source_system = o.source_system
inner join {{ ref('dim_customer') }} dc
    on dc.customer_id = o.customer_id
inner join {{ ref('dim_employee') }} de
    on de.employee_id = o.employee_id
inner join {{ ref('dim_product') }} dp
    on dp.product_id = od.product_id
left join {{ ref('dim_shipper') }} ds
    on ds.shipper_id = o.shipper_id