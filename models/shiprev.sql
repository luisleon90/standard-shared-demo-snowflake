select 
    date_part('year', ship_date) as ship_year,
    ship_mode,
    sum(gross_item_sales_amount) as total_revenue
from 
    {{ ref('fct_order_items') }}
group by 
    1, 2
order by 
    1, 2;