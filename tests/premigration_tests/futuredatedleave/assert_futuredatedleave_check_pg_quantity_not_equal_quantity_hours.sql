--check when the unit is hours then pg quantity should be equal to quantity_hours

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
    PG_Quantity <> Quantity_Hours 
    and 
    TypeOfUnits = 'Hours'
