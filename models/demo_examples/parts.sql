{{
  config(
    post_hook = "call ANALYTICS.DBT_EONGARO.tpch_parts();"
  )
}}
select 1 as one
--{{ tpch_parts()}}
