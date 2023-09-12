SELECT
    orders.*
    , customer.nation
    , customer.market_segment
FROM
    {{ ref('fct_orders') }} AS orders
    LEFT JOIN {{ ref('dim_customers') }} AS customer
on orders.customer_key=customer.customer_key