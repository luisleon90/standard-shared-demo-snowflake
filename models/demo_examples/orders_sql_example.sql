with orders as (
    
    select * from analytics.prod_emea.stg_tpch_orders

),

line_item as (

    select * from analytics.prod_emea.stg_tpch_line_items

)
select 
line_item.*,
    
    (line_item.extended_price/nullif(line_item.quantity, 0))::decimal(16,3) as base_price,
    (base_price * (1 - line_item.discount_percentage))::decimal(16,3) as discounted_price

from
    orders
inner join line_item
        on orders.order_key = line_item.order_key
order by
    orders.order_date