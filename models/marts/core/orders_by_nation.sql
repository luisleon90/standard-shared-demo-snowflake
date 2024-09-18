{{
    config(
        materialized='table',
        grants = {'select': ['sa_mark_1']}
    )
}}
SELECT
    orders.*
    , customers.nation
    , customers.region
    , customers.market_segment
FROM {{ ref('fct_orders') }} AS orders
    LEFT JOIN {{ ref('dim_customers') }} AS customers
        ON orders.customer_key = customers.customer_key
