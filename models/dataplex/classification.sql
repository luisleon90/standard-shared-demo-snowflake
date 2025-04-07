{{
    config(
        materialized = "table",
        labels = {'owner': 'central_team', 'classification': 'has_pii'}
    )
}}

select * from {{ ref('fct_orders')}}

