with fct_orders as (
    select * from analytics.prod_emea.fct_orders
)

select 
    customer_key,
    sum(net_item_sales_amount) as total_net_sales,
    sum(gross_item_sales_amount) as total_gross_sales
from fct_orders
group by customer_key