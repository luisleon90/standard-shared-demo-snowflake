select
    orders.*
    , customer.nation
    , customer.region
    , customer.market_segment
from
    {{ ref('fct_orders') }} as orders
    left join
        {{ ref('dim_customers') }} as customer
        on orders.customer_key = customer.customer_key
