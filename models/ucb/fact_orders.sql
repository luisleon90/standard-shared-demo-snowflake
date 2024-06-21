{{
    config(
        materialized='incremental',
        unique_key='customer_id',
        transiant=false
    )
}}

select 
    customer_id,
    count(distinct order_id) as lifetime_orders,
    sum(price) as lifetime_value --this includes returned orders
from {{ ref('staging_orders') }}
group by customer_id