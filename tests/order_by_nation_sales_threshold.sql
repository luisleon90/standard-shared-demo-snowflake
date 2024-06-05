select *
from {{ ref('orders_by_nation') }}
Where gross_item_sales_amount < 0