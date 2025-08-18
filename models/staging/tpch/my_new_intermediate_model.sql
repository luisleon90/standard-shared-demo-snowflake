with x as (

Select * from {{ ref('stg_tpch__nation') }}

)

Select * from x