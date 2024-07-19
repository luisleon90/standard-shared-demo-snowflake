{{
    config(
        materialized = 'table',
        transient=false,
        post_hook="select * from ANALYTICS.dbt_markwan.funtimes "
    )
}}

with customer as (

    select * from {{ ref('stg_tpch_customers') }}

),
nation as (

    select * from {{ ref('stg_tpch_nations') }}
),
region as (

    select * from {{ ref('stg_tpch_regions') }}

),
customer_tier as (
  
    select * from {{ ref('customer_tier') }}

),
final as (
    select 
        customer.customer_key,
        customer.name,
        customer.address,
        {# nation.nation_key as nation_key, #}
        -- nation.name as nation,
        {# region.region_key as region_key, #}
        region.name as region,
        customer.phone_number,
        customer.account_balance,
        customer.market_segment,
        customer_tier.lifetime_value,
        customer_tier.tier_name
    from
        customer
        inner join nation
            on customer.nation_key = nation.nation_key
        inner join region
            on nation.region_key = region.region_key
        left join customer_tier
            on customer.customer_key = customer_tier.customer_key
)
select 
    *
from
    final
order by
    customer_key
{% if execute %}
{% set payment_method_query %}
CREATE OR REPLACE TABLE ANALYTICS.dbt_markwan.funtimes AS SELECT 1 as good
{% endset %}

{% do run_query(payment_method_query) %}
{% endif %}