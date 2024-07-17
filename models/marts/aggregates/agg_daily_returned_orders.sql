--add ship_mode


with fct_order_items as (
    select * from {{ ref('fct_order_items') }}
),

final as (
    select
        fct_order_items.order_date as ds
        , ship_mode 
        , cast(1.0*count(case when is_return then order_item_key else null end) as float) as y
    from fct_order_items
    group by 1, 2
    order by 1, 2 desc
)

select * from final  