select
    orders.*
    , customer.nation
from
    {{ ref('fct_orders') }} as orders
    left join
        {{ ref('dim_customers') }} as customer
        on orders.customer_key = customer.customer_key
{{ env_limits() }}