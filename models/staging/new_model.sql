select
    order_id,
    order_date,
    order_age
from
    {{ ref('fct_orders') }}