-- Leave request cannot be more than the profiled hours
-- Friday

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
Quantity_Hours as QuantityHours
, HoursFriday as Hours_Friday
, * 
FROM 
[DM_PRE_MIG_CHECKS].dbo.dm_PA2001_Absences_Future_NWBELF_APR21 
    where 
    MatchOnProfile = 'Y'	
    AND 
    PG_LeaveStartDate = PG_LeaveEndDate 
    AND 
    DateName(dw,PG_LeaveStartDate) = 'Friday' 
    AND 
    Quantity_Hours > HoursFriday