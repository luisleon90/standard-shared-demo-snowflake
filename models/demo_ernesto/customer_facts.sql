{{
    config(
        materialized='table'
    )
}}

select
    customer_id,
    count(distinct order_id) as lifetime_orders,
    sum(price_paid) as lifetime_value

from {{ ref('staging_orders') }}
group by customer_id
