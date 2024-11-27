SELECT
    orders.*
    , customers.nation
    , customers.market_segment
    , customers.region
FROM
    {{ ref('dim_customers') }} AS customers
        JOIN
        {{ ref('fct_orders') }} AS orders
        ON
            customers.customer_key = orders.customer_key
