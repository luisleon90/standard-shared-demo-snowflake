
with orders as (
    
    select * from {{ ref('stg_tpch_orders') }}

),

line_item as (

    select * from {{ ref('stg_tpch_line_items') }}

),
join_cols as (
select 

    line_item.order_item_key,
    orders.order_key,
    orders.customer_key,
    line_item.part_key,
    line_item.supplier_key,
    orders.order_date,
    orders.status_code as order_status_code,
    
    
    line_item.is_return,
    
    line_item.line_number,
    line_item.status_code as order_item_status_code,
    line_item.ship_date,
    line_item.commit_date,
    line_item.receipt_date,
    line_item.ship_mode,
    line_item.extended_price,
    line_item.quantity,
    line_item.discount_percentage,
    line_item.extended_price as gross_item_sales_amount,
    line_item.tax_rate
from
    orders
inner join line_item
        on orders.order_key = line_item.order_key
),
calc_cols1 as (
    select
        *,
    -- extended_price is actually the line item total,
    -- so we back out the extended price per item
    cast( (extended_price / nullif(quantity, 0)) as decimal(16,3)) as base_price,

    -- We model discounts as negative amounts
    cast((-1 * extended_price * discount_percentage) as decimal(16,3)) as item_discount_amount,
    cast((extended_price * (1 - discount_percentage)) as decimal(16,3)) as discounted_item_sales_amount
    from join_cols
),
calc_cols2 as (
    select
    *,
    cast((base_price * (1 - discount_percentage)) as decimal(16,3)) as discounted_price,
    cast(((gross_item_sales_amount + item_discount_amount) * tax_rate) as decimal(16,3)) as item_tax_amount
    FROM calc_cols1
),
calc_cols3 as (
    select
    *,
    cast(
        (
        gross_item_sales_amount + 
        item_discount_amount + 
        item_tax_amount
    ) as decimal(16,3)) as net_item_sales_amount
    from calc_cols2
)
select
    * 
from calc_cols3
order by
    order_date