{{
    config(
        materialized='incremental',
        unique_key='customer_key'
    )
}}

select
    customer_key,
    sum(total_price) as customer_ltv,
    count(distinct order_key) as order_ltv

from {{ ref('stg_tpch_orders') }}
group by 1
