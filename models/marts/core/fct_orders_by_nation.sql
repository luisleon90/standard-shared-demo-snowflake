SELECT
    orders.*
    , customer.nation
    , customer.market_segment
FROM
    {{ ref('fct_orders') }} AS orders
    LEFT JOIN
        {{ ref('dim_customers') }} AS customers
        ON orders.customer_key = customers.customer_key
