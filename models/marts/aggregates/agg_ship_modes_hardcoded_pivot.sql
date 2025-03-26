/* Create a pivot table with hard-coded columns based on a query of the ship modes that are in the system */

with merged as (
    select
        extract(year from order_date) as order_year,
        ship_mode,
        gross_item_sales_amount
    from {{ ref('fct_order_items') }}
)

select
    * 
from
    merged
pivot (
    sum(gross_item_sales_amount) 
    for ship_mode in (
        'AIR', 
        'REG AIR', 
        'FOB', 
        'RAIL', 
        'MAIL', 
        'SHIP', 
        'TRUCK'
    )
) 

order by order_year
