
{{ dbt_utils.date_spine(
    datepart="day",
    start_date="date(1992, 1, 1)",
    end_date=dateadd("year", 1, "current_date"),
   )
}} 



