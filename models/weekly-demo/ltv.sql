{{
    config(
        materialized='incremental',
        unique_key='customer_id'
    )
}}

select 
    customer_id,
    sum(total_price_paid) as customer_lifetime_value,
    count(distinct order_id) as customer_lifetime_orders

from {{ ref('staging_orders') }}
group by 1