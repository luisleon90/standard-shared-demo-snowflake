select
    orders.*
    , customers.nation
    , customers.market_segment
    , customers.region
from
    {{ ref('fct_orders') }} as orders
        join
        {{ ref('dim_customers') }} as customers
        on
            orders.customer_key = customers.customer_key