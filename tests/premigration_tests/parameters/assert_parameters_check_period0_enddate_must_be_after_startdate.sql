--Check period0 enddate muct be after startdate

with test_stg_parameters as (
    select
        *
    from
        {{ ref('Parameters')}}
)
select 
    'Period 0 End Date must be AFTER the Start Date' as comments
    , * 
from 
    test_stg_parameters 
where 
    DM_Period0_End < DM_Period0_Start
