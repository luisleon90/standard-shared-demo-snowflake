select
{{dbt_utils.star(ref('fct_orders'))}}
from {{ ref('fct_orders') }}