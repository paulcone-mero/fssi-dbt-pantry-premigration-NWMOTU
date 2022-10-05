--Check Golive enddate muct be after startdate

with test_stg_parameters as (
    select
        *
    from
        {{ ref('Parameters')}}
)
select 
    'Go Live End Date must be AFTER the Start Date' as comments
    , * 
from 
    test_stg_parameters 
where 
    DM_GoLive_End < DM_GoLive_Start
