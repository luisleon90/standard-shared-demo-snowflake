SELECT
    orders.*
    , customers.nation
    , customers.market_segment
    , customers.region
FROM {{ ref('fct_orders') }} AS orders
    LEFT JOIN {{ ref('dim_customers') }} AS customers
        ON orders.customer_key = customers.customer_key
