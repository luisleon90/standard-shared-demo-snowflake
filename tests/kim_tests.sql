
select * from {{ ref('fct_orders') }} where return_count > 10