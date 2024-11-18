SELECT
    orders.*
    , customers.nation
FROM {{ ref('dim_customers') }} AS customers
        JOIN {{ ref('fct_orders') }} AS orders
        ON customers.customer_key = orders.customer_key
