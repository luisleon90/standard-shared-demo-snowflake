SELECT
    o.*
    , c.nation
    , c.region
    , c.market_segment
FROM
    {{ ref('fct_orders') }} AS o
    LEFT JOIN
        {{ ref('dim_customers') }} AS c
        ON
            o.customer_key = c.customer_key
