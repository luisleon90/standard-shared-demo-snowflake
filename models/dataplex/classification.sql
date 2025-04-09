{{
    config(
        materialized = "table",
        labels = {'owner': 'central_team', 'classification': 'has_pii', 'team': 'wildcats'}
    )
}}

select * from {{ ref('fct_orders')}}

