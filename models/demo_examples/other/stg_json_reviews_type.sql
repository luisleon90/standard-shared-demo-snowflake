{{
    config(
        materialized='table'
    )
}}

{{ json_to_model_sql_types( 
    source_or_model = source('reviews', 'json_reviews'),
    json_column = 'json'
) }}