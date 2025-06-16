import bigframes.pandas as bpd

def model(dbt, session):
    dbt.config(submission_method="bigframes")
    
    # Example creating a dataframe
    data = {
        'id': [0, 1, 2],
        'name': ['Brian Davis', 'Isaac Smith', 'Marie White'],
        'birthday': ['2024-03-14', '2024-01-01', '2024-11-07']
    }
    bdf = bpd.DataFrame(data)
    
    # Example date conversion
    bdf['birthday'] = bpd.to_datetime(bdf['birthday'])
    bdf['birthday'] = bdf['birthday'].dt.date
    
    return bdf