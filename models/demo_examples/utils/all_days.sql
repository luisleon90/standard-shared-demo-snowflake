
{{ dbt_utils.date_spine(
    datepart="day",
    start_date="from_iso8601_date('1992-01-01')",
    end_date="date_add('year', 1, current_date)"
   )
}} 