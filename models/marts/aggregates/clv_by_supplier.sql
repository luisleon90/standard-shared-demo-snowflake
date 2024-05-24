
{{
    config(
        materialized = 'table',
        tags = ['finance']
    )
}}

-- Reference the fct_order_items and dim_suppliers models as dependencies
with order_items as (
    select * from {{ ref('fct_order_items') }}
),
suppliers as (
    select * from {{ ref('dim_suppliers') }}
),

-- Perform joins and aggregations to calculate CLV based on orders and suppliers
clv_based_on_orders_and_suppliers as (
    select 
        order_items.customer_key,
        suppliers.supplier_key,
        count(distinct order_items.order_key) as total_orders,
        sum(order_items.gross_item_sales_amount) as total_revenue,
        avg(order_items.net_item_sales_amount) as average_net_sales_amount,
        sum(order_items.discounted_item_sales_amount) as total_discounted_sales_amount,
        sum(order_items.item_discount_amount) as total_item_discount_amount,
        sum(order_items.item_tax_amount) as total_item_tax_amount
    from 
        order_items
    left join 
        suppliers
    on 
        order_items.supplier_key = suppliers.supplier_key
    group by 
        order_items.customer_key, suppliers.supplier_key
)

-- Select the aggregated CLV metrics
select 
    customer_key,
    supplier_key,
    total_orders,
    total_revenue,
    average_net_sales_amount,
    total_discounted_sales_amount,
    total_item_discount_amount,
    total_item_tax_amount
from 
    clv_based_on_orders_and_suppliers
