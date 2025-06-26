with fct_order_items as (
    select * from {{ ref("fct_order_items")}}
)

select *
from fct_order_items