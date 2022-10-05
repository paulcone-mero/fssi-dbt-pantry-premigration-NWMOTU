-- If zero profiled hours, WScode s/be D0-T0-0-0-0-0-0-0-0 (no prefix of R-)

with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
)

select 
    * 
from  
    test_stg_dm_workschedules
Where 
    TotalProfiledHours = '0.00'
    AND 
    WScode = 'R-D0-T0-0-0-0-0-0-0-0' 