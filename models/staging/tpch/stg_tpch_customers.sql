{{
    config(
        materialized='table'
    )
}}

with
source_table as (select * from {{ source('tpch', 'customer') }}),

final as (

    select

        c_custkey as customer_key,
        
            
            {{ dbt_utils.generate_surrogate_key(['c_name', 'c_address']) }}
            as anonimized_data,
        c_name as name,
        c_address as address,
        c_nationkey as nation_key,
        c_phone as phone_number,
        c_acctbal as account_balance,
        c_mktsegment as market_segment,
        c_comment as comment

    from source_table

)

select * from final
