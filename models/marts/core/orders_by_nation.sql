select
    orders.*
    , customers.nation
    , customers.region
    , customers.market_segment
from
    {{ ref('dim_customers') }} as customers
        join
        {{ ref('fct_orders') }} as orders
        on
            customers.customer_key = orders.customer_key
