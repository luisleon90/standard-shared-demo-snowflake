SELECT
    orders.*
    , customers.region
    , customers.nation
    , customers.market_segment
    FROM {{ ref('fct_orders') }} AS orders
    LEFT JOIN {{ ref('dim_customers') }} AS customers
    on orders.customer_key = customers.customer_key