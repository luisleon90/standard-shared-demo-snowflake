with dim_suppliers as (
    select * from {{ ref('dim_suppliers') }}
),
fct_order_items as (
    select * from {{ ref('fct_order_items') }}
)

select 
   *,
    datediff(day, order_date, ship_date) as average_ship_time
from fct_order_items
join dim_suppliers on fct_order_items.supplier_key = dim_suppliers.supplier_key

