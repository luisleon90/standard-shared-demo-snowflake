select
    order_key as orderkeys,
    order_date as date,
    1 as id
from {{ ref('fct_order_items') }}
