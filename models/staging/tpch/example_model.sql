

select * 
from {{ ref('fct_order_items') }}
limit 5 