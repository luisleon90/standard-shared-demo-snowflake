import pandas as pd
import numpy as np

def model(dbt, session):
    dbt.config(
    materialized="table", # the incremental materialization is also supported
    packages=['pandas','numpy'] # how to import python libraries in dbt's context
    )

    # referemce data from the fct_oilfield_services model
    fct_oilfield_services = dbt.ref("fct_oilfield_services").to_pandas()

    # Encode service_type as numeric
    service_cost = fct_oilfield_services["SERVICE_COST"]
    service_type_encoded = fct_oilfield_services["SERVICE_TYPE"].astype("category").cat.codes

    # # Prepare variables for correlation
    variables = {
        "service_cost": service_cost,
        "service_type_encoded": service_type_encoded,
    }

    # # Calculate pairwise correlations using corrcoef
    correlation_results = []
    variable_names = list(variables.keys())

    for i, var1 in enumerate(variable_names):
        for j, var2 in enumerate(variable_names):
            if i <= j:  # Avoid duplicate pairs (symmetrical matrix) and self-correlation
                correlation = np.corrcoef(variables[var1], variables[var2])[0, 1]
                correlation_results.append({
                    "variable_1": var1,
                    "variable_2": var2,
                    "correlation": correlation
                })

    # # Convert results to a DataFrame for dbt output
    correlation_df = pd.DataFrame(correlation_results)

    # # Output the correlation analysis
    return correlation_df
