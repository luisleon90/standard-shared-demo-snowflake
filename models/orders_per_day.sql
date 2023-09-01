with dates as (
    select * from {{ ref('dim_calendar') }}
), 
orders as (
    select order_key, 
    order_date
     from {{ ref('stg_tpch_orders') }}
)
select dates.date_day as date_of_the_orders, 
count(orders.order_key) as total_orders
from dates 
left join orders on 
dates.DATE_DAY = orders.order_date 
group by 1