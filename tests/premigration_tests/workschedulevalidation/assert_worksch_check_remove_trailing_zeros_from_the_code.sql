-- Remove trailing zeroes FROM the code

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
WHERE
    wscode in ('.00','.5')