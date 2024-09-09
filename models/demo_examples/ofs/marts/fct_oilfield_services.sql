-- models/fct_oilfield_services.sql
with fact_data as (
    select
        os.id as service_id,
        os.service_type,
        os.service_date,
        os.service_cost,
        wells.dbt_scd_id as well_surrogate_key  -- Joining on surrogate key from the snapshot
    from {{ ref('stg_of_services') }} os  -- referencing staged raw_of_services data
    left join {{ ref('dim_well_snapshot') }} wells  -- referencing the snapshot for wells
        on os.well_id = wells.well_id
        and os.service_date between wells.DBT_VALID_FROM and coalesce(wells.DBT_VALID_TO, to_date('2999-12-31'))
)
select * from fact_data
