{{
    config(
        materialized='table'
    )
}}

select order_key as my_orders_key, 
sum(total_price) as total_my_order
from {{ ref('stg_tpch_orders') }}
group by 1