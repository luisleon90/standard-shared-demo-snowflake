with source as (

    select * from {{ source('tpch', 'partsupply') }}

),

renamed as (

    select
        -- Temporarily removed generate_surrogate_key
        to_hex(md5(cast(coalesce(cast(ps_partkey as string), '_dbt_utils_surrogate_key_null_') || '-' || coalesce(cast(ps_suppkey as string), '_dbt_utils_surrogate_key_null_') as string))) as part_supplier_key,
        ps_partkey as part_key,
        ps_suppkey as supplier_key,
        ps_availqty as available_quantity,
        ps_supplycost as cost,
        ps_comment as comment

    from source

)

select * from renamed