-- Leave request cannot be more than the profiled hours
-- Tuesday

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    Quantity_Hours as QuantityHours
    , HoursTuesday as Hours_Tuesday
    , * 
FROM 
    test_stg_advance_leave
where 
    MatchOnProfile = 'Y'	
    AND 
    PG_LeaveStartDate = PG_LeaveEndDate 
    AND 
    DateName(dw,PG_LeaveStartDate) = 'Tuesday' 
    AND 
    Quantity_Hours > HoursTuesday