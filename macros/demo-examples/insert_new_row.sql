{% macro insert_new_row() %}

INSERT INTO analytics.dbt_mburke.table_with_values (run_date, value)
    SELECT current_date, DATEADD(year, 1, TO_DATE(SELECT MAX(value) FROM analytics.dbt_mburke.table_with_values));

{% endmacro %}

