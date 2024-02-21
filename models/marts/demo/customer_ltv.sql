{{
    config(
        materialized='table',
        transient=False
    )
}}

select 
customer_key, 
order_key,
count(distinct order_key) as lifetime_orders,
sum(total_price) as lifetime_value

from {{ ref('stg_tpch_orders') }}
group by customer_key, order_key