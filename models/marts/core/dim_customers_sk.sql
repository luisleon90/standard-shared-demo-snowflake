with customers as (
    select * from {{ ref('dim_customers') }}
),

final as (
    select

    {{ dbt_utils.generate_surrogate_key(['name', 'address','nation','region']) }} as surrogate_key
     ,HASH(  {{ dbt_utils.generate_surrogate_key(['name', 'address','nation','region']) }})    as int_surrogate_key
        , customers.*
    from customers
)

select * from final
