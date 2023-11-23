with date_spine as (
    ({{ dbt_utils.date_spine(
    datepart="month",
    start_date="cast('1995-01-01' as date)",
    end_date="cast('1998-01-01' as date)"
   )
    }})
)

select
  {{ dbt_utils.generate_surrogate_key([
            'date_spine.date_month', 
            'nation', 'region',
            'market_segment']) }} as surrogate_key_hash
    , date_spine.date_month as order_month
    , customer.nation as nation
    , customer.region as region
    , customer.market_segment as market_segment
    , SUM(orders.gross_item_sales_amount) as gross_item_sales_amount
from
    date_spine
    left join {{ ref('fct_orders') }} as orders
        on DATE_TRUNC('MONTH', orders.order_date) = date_spine.date_month
    left join
        {{ ref('dim_customers') }} as customer
        on orders.customer_key = customer.customer_key
group by
    order_month
    , dim_customers.nation
    , region
    , market_segment
