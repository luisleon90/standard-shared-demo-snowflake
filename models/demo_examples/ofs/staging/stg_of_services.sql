-- models/stg_raw_of_services.sql
with raw_services_data as (
    select
        id as service_id,
        well_id,
        service_type,
        service_date,
        service_cost
    from {{ source('raw_oilfield', 'raw_of_services') }}  -- referencing raw_of_services data
)
select * from raw_services_data
