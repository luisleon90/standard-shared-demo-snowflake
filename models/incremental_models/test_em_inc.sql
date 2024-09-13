{{
    config(
        materialized='incremental',
        unique_key='id',
        database='test_colin_t'
    )
}}

select
    *

from {{ ref('test_source') }}


{% if is_incremental() %}
  where id >= (select max(id) from {{ this }})
{% endif %}
