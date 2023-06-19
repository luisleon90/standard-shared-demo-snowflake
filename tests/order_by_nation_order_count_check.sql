select *
    From 
        {{ ref('order_by_nation') }}
    where
        order_count <= 0