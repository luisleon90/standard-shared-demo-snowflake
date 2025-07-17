select 
    *
from {{ ref('fct_order_items') }}
where ship_mode not in ('AIR', 'REG AIR', 'TRUCK', 'RAIL', 'FOB', 'SHIP', 'MAIL')
