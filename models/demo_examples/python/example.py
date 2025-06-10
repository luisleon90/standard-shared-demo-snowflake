

def model(dbt, session):

    my_sql_model_df = dbt.ref("dim_parts")

    return my_sql_model_df