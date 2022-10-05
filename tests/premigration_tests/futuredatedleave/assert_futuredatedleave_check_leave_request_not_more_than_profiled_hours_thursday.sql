-- Leave request cannot be more than the profiled hours
-- Thursday

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    Quantity_Hours as QuantityHours
    , HoursThursday as Hours_Thursday
    , * 
FROM 
    test_stg_advance_leave 
where 
    MatchOnProfile = 'Y'	
    AND 
    PG_LeaveStartDate = PG_LeaveEndDate 
    AND 
    DateName(dw,PG_LeaveStartDate) = 'Thursday' 
    AND 
    Quantity_Hours > HoursThursday