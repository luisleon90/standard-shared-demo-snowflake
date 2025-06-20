select
    order_date
    ,clerk_name
    ,count(order_key)
from {{ref('fct_orders')}}
group by 1,2

