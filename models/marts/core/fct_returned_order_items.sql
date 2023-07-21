{{ config(materialized="table", tags=["finance"]) }}


select 
    {{ dbt_utils.star(from=ref("fct_order_items")) }}
from {{ ref("fct_order_items") }}
where is_return
