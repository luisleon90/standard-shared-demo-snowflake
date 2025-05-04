{{
    config(
        materialized = 'table',
    )
}}

with days as (

    {{
        dbt_utils.date_spine(
            'day',
            "date(1990, 1, 1)",
            "date(2027, 1, 1)"
        )
    }}

),

final as (
    select cast(date_day as date) as date_day
    from days
)

select * from final