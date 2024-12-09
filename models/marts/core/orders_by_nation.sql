
select
    orders.*
    , customers.nation
    , customers.market_segment
    , customers.region
from
    {{ ref('dim_customers') }} as customers
        join
        {{ ref('fct_orders') }} as orders
        on
            customers.customer_key = orders.customer_key