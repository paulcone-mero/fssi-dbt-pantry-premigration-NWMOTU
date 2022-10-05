-- Leave spans more than one day
with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

Select 
    * 
from 
    test_stg_advance_leave
where 
    MatchOnProfile = 'Y' 
    AND 
    PG_LeaveStartDate <> PG_LeaveEndDate 
	--ORDER BY LegacyEmpID 