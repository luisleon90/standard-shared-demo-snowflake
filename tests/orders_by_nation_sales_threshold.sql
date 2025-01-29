{{
    config(
        severity='warn',
        error_if = '>10'
    )
}}
select * FROM
{{ ref('orders_by_nation') }} 
WHERe gross_item_sales_amount < 1000