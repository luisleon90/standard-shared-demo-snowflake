{{
    config(
        materialized='view'
    )
}}
SELECT
    orders.*
    , customer.nation
    , customer.region
    , customer.market_segment
FROM
    {{ ref('fct_orders') }} AS orders
    LEFT JOIN
        {{ ref('dim_customers') }} AS customer
        ON orders.customer_key = customer.customer_key
