with orders as (
    select * from {{ ref('stg_tpch_orders') }}
),

line_item as (
    select * from {{ ref('stg_tpch_line_items') }}
),

order_items_calculated as (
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
        -- Calculate base_price first
        {{ money('line_item.extended_price / NULLIF(line_item.quantity, 0)') }} as base_price,
        line_item.discount_percentage,
        line_item.tax_rate
    from orders
    inner join line_item
        on orders.order_key = line_item.order_key
),

final as (
    select
        *,
        -- Now you can safely reference previously calculated columns
        {{ money('base_price * (1 - discount_percentage)') }} as discounted_price,
        extended_price as gross_item_sales_amount,
        {{ money('extended_price * (1 - discount_percentage)') }} as discounted_item_sales_amount,
        {{ money('-1 * extended_price * discount_percentage') }} as item_discount_amount,
        {{ money('(extended_price + (-1 * extended_price * discount_percentage)) * tax_rate') }} as item_tax_amount,
        {{ money('extended_price + (-1 * extended_price * discount_percentage) + ((extended_price + (-1 * extended_price * discount_percentage)) * tax_rate)') }} as net_item_sales_amount
    from order_items_calculated
)

select *
from final
order by order_date
