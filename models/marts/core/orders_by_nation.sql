

SELECT
    orders.*
    , {{ dbt_utils.generate_surrogate_key(['nation', 'region', 'order_key']) }} as orders_by_nation_sk
    , customers.nation
    , customers.region
    , customers.market_segment
    , {{ cents_to_dollars('GROSS_ITEM_SALES_AMOUNT', precision=2)}}
FROM {{ ref('fct_orders') }} AS orders
    LEFT JOIN
        {{ ref('dim_customers') }} AS customers
        ON orders.customer_key = customers.customer_key
