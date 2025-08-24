with src as (
  select *
  from {{ ref('stg_tpch_orders') }}
)
select
  {{ dbt_utils.generate_surrogate_key(['order_id']) }} as order_sk, --- leveraging standard tools
  order_key,
  customer_key,
  order_amount,
  order_status,
  order_timestamp
  {{ dim_fact_common_columns() }}  -- our shared "template" macro
from src;