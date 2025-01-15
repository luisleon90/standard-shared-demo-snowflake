select distinct mbr_id
from {{ source('poc', 'distr_med_surg') }}
