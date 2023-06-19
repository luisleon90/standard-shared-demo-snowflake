SELECT
    orders.*
    , customer.nation
    , customer.market_segment
    , customer.region
FROM
    {{ ref('fct_orders') }} AS orders
    LEFT JOIN
        {{ ref('dim_customers') }} AS customer
        ON orders.customer_key = customer.customer_key
