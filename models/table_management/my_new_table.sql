{{
    config(
        materialized='raw_sql'
    )
}}

create table analytics.dbt_smcintyre.my_raw_table (
    my_int_col int,
    my_str_col varchar
)
