{{
    config(
    tags=["CI_TEST"]
    )
}}

{{ 
  audit_helper.compare_all_columns(
    a_relation=ref('fct_orders'),
    b_relation=api.Relation.create(database='analytics', schema='analytics', identifier='fct_orders'),
    exclude_columns=['updated_at'], 
    primary_key='order_key'
  ) 
}}
where not perfect_match