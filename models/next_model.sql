{{
    config(
        materialized='table'
    )
}}

select my_lucky_number * 2
from {{ ref('just_a_model') }}
