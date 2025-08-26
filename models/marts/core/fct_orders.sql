--change
{{
    config(
        materialized = 'table',
        tags=['finance']
    )
}}

with orders as (
    
    select * from {{ ref('stg_tpch_orders') }} 

),
order_item as (
    
    select * from {{ ref('order_items') }}

),
order_item_summary as (

    select 
        order_key,
        sum(gross_item_sales_amount) as gross_item_sales_amount,
        sum(item_discount_amount) as item_discount_amount,
        sum(item_tax_amount) as item_tax_amount,
        sum(net_item_sales_amount) as net_item_sales_amount,
        count_if( is_return = true ) as return_count
    from order_item
    group by
        1
),
final as (

    select 

        orders.order_key, 
        orders.order_date,
        datediff(day, orders.order_date, current_date) as order_age,
        convert_timezone('UTC', 'America/Chicago', orders.order_time) as order_time,
        orders.customer_key,
        orders.status_code,
        orders.priority_code,
        orders.clerk_name,
        orders.ship_priority,     
        1 as order_count,
        order_item_summary.return_count,             
        order_item_summary.gross_item_sales_amount,
        order_item_summary.item_discount_amount,
        order_item_summary.item_tax_amount,
        order_item_summary.net_item_sales_amount
    from
        orders
        inner join order_item_summary
            on orders.order_key = order_item_summary.order_key

    union all

    select 

        -1 as order_key, 
        null as order_date,
        null as order_age,
        null as order_time,
        null as customer_key,
        null as status_code,
        null as priority_code,
        null as clerk_name,
        null as ship_priority,     
        null as order_count,
        null as return_count,             
        null as gross_item_sales_amount,
        null as item_discount_amount,
        null as item_tax_amount,
        null as net_item_sales_amount
)
select 
    *
from
    final

order by
    order_date