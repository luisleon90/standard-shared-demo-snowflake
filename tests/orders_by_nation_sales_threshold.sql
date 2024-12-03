{{
    config(
        severity='warn'
    )
}}
select
*
FROM {{ ref('orders_by_nation') }}
WHERE gross_item_sales_amount < 1000