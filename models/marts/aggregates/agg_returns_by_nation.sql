with fct_order_items as (
    select * from {{ ref('fct_order_items') }}
),
dim_customer as (
    select * from {{ ref('dim_customers') }}
),
final as (
    select 
        nation
        , sum(case when is_return then 1 else 0 end) / count(*) as return_rate
    from fct_order_items
    left join dim_customer
    on fct_order_items.customer_key = dim_customer.customer_key  
    group by 1
)
select * from final