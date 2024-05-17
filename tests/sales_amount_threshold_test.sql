select
* 
from {{ ref('order_by_nation') }}
where gross_item_sales_amount < 0