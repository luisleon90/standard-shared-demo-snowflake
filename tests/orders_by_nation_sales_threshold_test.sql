{{
    config(
        severity='warn',
        error_if = '>10'
    )
}}
select *
from {{ ref('orders_by_nation') }}
where GROSS_ITEM_SALES_AMOUNT<1000