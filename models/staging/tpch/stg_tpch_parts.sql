with source as (

    select * from {{ source('tpch', 'part') }}

),

renamed as (

    select
    
        p_partkey as part_key,
        p_name as name,
        p_mfgr as manufacturer,
        p_brand as brand,
        p_type as type,
        p_size as size,
        p_container as container,
        p_retailprice as retail_price,
        UPPER(p_comment) as comment

    from source

)

select * from renamed
where part_key > 500