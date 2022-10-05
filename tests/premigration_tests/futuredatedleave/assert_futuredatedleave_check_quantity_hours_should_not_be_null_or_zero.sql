--check quantity hours should not be null or 0

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)


select 
    * 
from 
    test_stg_advance_leave
where 
    Quantity_Hours = '0' 
    OR 
    Quantity_Hours IS NULL
