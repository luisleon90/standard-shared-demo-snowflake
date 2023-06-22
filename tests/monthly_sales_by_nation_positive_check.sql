{{
    config(
        enabled=true,
        severity='error'
    )
}}

select *
from {{ ref('monthly_sales_by_nation') }}
where
    gross_item_sales_amount is not null
    and gross_item_sales_amount <= 1000
