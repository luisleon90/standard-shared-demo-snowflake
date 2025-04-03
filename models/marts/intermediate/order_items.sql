
WITH orders AS (
    
    SELECT 
        *
    FROM 
        {{ ref('stg_tpch_orders') }}

),

line_item AS (

    SELECT 
        *
    FROM 
        {{ ref('stg_tpch_line_items') }}

)

SELECT 
    line_item.order_item_key,
    orders.order_key,
    orders.customer_key,
    line_item.part_key,
    line_item.supplier_key,
    orders.order_date,
    orders.status_code AS order_status_code,
    CASE 
        WHEN orders.status_code = 'completed' THEN TRUE
        ELSE FALSE
    END AS is_order_completed,
    line_item.is_return,
    line_item.line_number,
    line_item.status_code AS order_item_status_code,
    line_item.ship_date,
    line_item.commit_date,
    line_item.receipt_date,
    line_item.ship_mode,
    line_item.extended_price,
    line_item.quantity,
    -- extended_price is actually the line item total,
    -- so we back out the extended price per item
    , (line_item.extended_price / NULLIF(line_item.quantity, 0)) AS base_price,
    line_item.discount_percentage,
    , (base_price * (1 - line_item.discount_percentage)) AS discounted_price,
    line_item.extended_price AS gross_item_sales_amount,
    , (line_item.extended_price * (1 - line_item.discount_percentage)) AS discounted_item_sales_amount,
    -- We model discounts as negative amounts
    , (-1 * line_item.extended_price * line_item.discount_percentage) AS item_discount_amount,
    line_item.tax_rate,
    , ((gross_item_sales_amount + item_discount_amount) * line_item.tax_rate) AS item_tax_amount,
    , (
        gross_item_sales_amount 
        + item_discount_amount 
        + item_tax_amount
    ) AS net_item_sales_amount,
    , (discounted_item_sales_amount + item_tax_amount) AS total_item_sales_amount

FROM
    orders
INNER JOIN line_item
    ON orders.order_key = line_item.order_key
ORDER BY
    6