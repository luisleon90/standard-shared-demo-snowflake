{{
    config(
        materialized='view'
    )
}}

with parts as (select * from {{ ref('dim_parts') }}),

order_items as (
        select * from {{ ref('order_items') }}),

 returned_order_items as (select part_key, order_date,
 count(*) as return_count
from {{ ref('order_items') }} where is_return = 'true' 
group by part_key, order_date
),


        final as (

            select
                p.manufacturer,
                p.name,
                o.order_date,
                o.return_count
            from returned_order_items as o
                left join parts as p on o.part_key = p.part_key
        )

select * from final
