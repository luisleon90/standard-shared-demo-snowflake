-- models/stg_raw_well.sql
with raw_well_data as (
    select
        well_id,
        well_name,
        location,
        drilling_company,
        created_date,
        last_updated_date
    from {{ source('raw_oilfield', 'raw_well') }}  -- referencing raw_well data
)
select * from raw_well_data