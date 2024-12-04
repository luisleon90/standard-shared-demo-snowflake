
with fct_order_items as (
    select * from {{ ref('fct_order_items') }}
),

final as (
    select
        fct_order_items.order_date as ds
        , cast(1.0*sum(is_return) as float) as y
    from fct_order_items
    group by 1
)

select * from final  