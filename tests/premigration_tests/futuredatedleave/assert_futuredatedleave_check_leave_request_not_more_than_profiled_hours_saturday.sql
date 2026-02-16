-- Leave request cannot be more than the profiled hours
-- Saturday

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
Quantity_Hours  as QuantityHours
, HoursSaturday as Hours_Saturday
, * 
FROM 
test_stg_advance_leave
	where 
    MatchOnProfile = 'Y'	
    AND 
    PG_LeaveStartDate = PG_LeaveEndDate 
    AND 
    DateName(dw,PG_LeaveStartDate) = 'Saturday' 
    AND 
    Quantity_Hours > HoursSaturday