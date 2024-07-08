select ship_mode, sum(gross_item_sales_amount)
from {{ ref('fct_order_items') }}
group by ship_mode