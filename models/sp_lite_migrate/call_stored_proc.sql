{{
  config(
    post_hook = "call ANALYTICS.DBT_EONGARO.TPCH_PARTS_STORED_PROC();"
  )
}}
select 1 as one
--{{ tpch_parts_stored_proc()}}