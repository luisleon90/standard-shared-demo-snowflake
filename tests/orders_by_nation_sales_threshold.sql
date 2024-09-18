{{
    config(
        severity='warn',
        error_if = '>10'

    )
}}
select
*
from {{ ref('orders_by_nation') }} 
where gross_item_sales_amount < 1000