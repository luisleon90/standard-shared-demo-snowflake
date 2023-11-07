{{
    config(
        materialized='incremental',
        unique_key='customer_id'
    )
}}

select
 customer_id,
 count(distinct order_id) as lifetime_orders,
 sum(price_kr) as lifetime_value
from {{ ref('staging_orders') }}
group by customer_id