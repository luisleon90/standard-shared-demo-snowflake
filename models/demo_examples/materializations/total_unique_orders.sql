select count(distinct order_id) as unique_orders
from {{ ref('inc_orders') }}