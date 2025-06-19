{{ config(materialized='table') }}

with hours as (
    {{ dbt.date_spine(
        'hour',
        "DATETIME(2000, 01, 01, 00, 00, 00)",
        "DATETIME(2025, 01, 01, 00, 00, 00)"
    ) }}
),

final as (
    select cast(date_hour as datetime) as date_hour
    from hours
)

select *
from final
-- filter the time spine to a specific range
where date_hour > datetime_sub(current_datetime(), interval 4 year)
  and date_hour < datetime_add(current_datetime(), interval 30 day)
