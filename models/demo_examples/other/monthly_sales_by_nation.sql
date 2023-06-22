{{
    config(
        enabled = true,
        materialized = 'table'
    )
}}

with customers as (
    select * from {{ ref('dim_customers') }}
)

, orders as (
    select *
    from {{ ref('fct_orders') }}
)

, final as (
    select
        {{ dbt_utils.generate_surrogate_key(['date_month', 'nation', 'region', 'market_segment']) }} as surrogate_key_hash
        , ds.date_month
        , c.nation
        , c.region
        , c.market_segment
        , SUM(o.gross_item_sales_amount) as gross_item_sales_amount
    from
        ({{ dbt_utils.date_spine(
            datepart="month",
            start_date="cast('1995-01-01' as date)",
            end_date="cast('1998-01-01'  as date)"
        )
        }}) as ds
        left join
            customers as c
        left join
            orders as o
            on
                DATE_TRUNC('month', o.order_date) = ds.date_month
                and o.customer_key = c.customer_key
    group by
        ds.date_month
        , c.nation
        , c.region
        , c.market_segment
)

select *
from final
{{ env_limits() }}
