{{ config(materialized='table') }}

-- Simplified Customer Insights Dashboard
-- Combines BigFrames customer analysis with order behavior from fct_orders only

with customer_base as (
    -- Reference the BigFrames Python model
    select * from {{ ref('customer_revenue_analysis') }}
),

order_details as (
    -- Get order patterns and behavior from fct_orders only
    select 
        customer_key,
        count(distinct order_key) as total_unique_orders,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        count(distinct date_trunc(order_date, month)) as active_months,
        avg(gross_item_sales_amount) as avg_gross_order_value,
        sum(item_discount_amount) as total_lifetime_discounts,
        sum(item_tax_amount) as total_lifetime_taxes,
        -- Order status patterns
        count(case when status_code = 'F' then 1 end) as fulfilled_orders,
        count(case when status_code = 'P' then 1 end) as pending_orders,
        count(case when status_code = 'O' then 1 end) as open_orders,
        -- Priority patterns
        avg(cast(ship_priority as float64)) as avg_ship_priority
    from {{ ref('fct_orders') }}
    group by customer_key
)

-- Final simplified customer insights
select 
    -- Basic customer info from BigFrames analysis
    cb.customer_key,
    cb.name as customer_name,
    cb.region,
    cb.total_revenue,
    cb.total_orders,
    cb.average_order_value,
    cb.above_median_revenue,
    cb.single_order,
    
    -- Order behavior patterns from fct_orders
    od.first_order_date,
    od.last_order_date,
    od.active_months,
    od.avg_gross_order_value,
    od.total_lifetime_discounts,
    od.total_lifetime_taxes,
    od.fulfilled_orders,
    od.pending_orders,
    od.open_orders,
    od.avg_ship_priority,
    
    -- Simple calculated business insights
    date_diff(current_date(), od.last_order_date, DAY) as days_since_last_order,
    cb.total_revenue / od.active_months as revenue_per_active_month,
    od.total_lifetime_discounts / cb.total_revenue as discount_to_revenue_ratio,
    
    -- Simplified customer lifecycle stage
    case 
        when cb.single_order then 'One_Time_Buyer'
        when date_diff(current_date(), od.last_order_date, DAY) > 365 then 'Dormant'
        when date_diff(current_date(), od.last_order_date, DAY) > 180 then 'At_Risk'
        when od.active_months >= 12 and cb.above_median_revenue then 'Loyal_High_Value'
        when od.active_months >= 6 then 'Regular_Customer'
        else 'New_Customer'
    end as customer_lifecycle_stage,
    
    -- Simple value tier
    case 
        when cb.total_revenue >= 10000 then 'Enterprise'
        when cb.total_revenue >= 5000 then 'Premium'
        when cb.total_revenue >= 1000 then 'Standard'
        else 'Basic'
    end as value_tier,
    
    -- Order fulfillment rate
    case 
        when od.total_unique_orders > 0 then od.fulfilled_orders * 100.0 / od.total_unique_orders
        else 0
    end as fulfillment_rate_percent

from customer_base cb
left join order_details od on cb.customer_key = od.customer_key

order by cb.total_revenue desc 