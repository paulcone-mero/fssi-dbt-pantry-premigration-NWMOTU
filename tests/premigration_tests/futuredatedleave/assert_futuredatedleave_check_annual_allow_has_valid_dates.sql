-- Check when allowance code is annual then there should be valid dates for leave start and end
-- if there is any records then need to raise it in JIRA
-- Leave records which do not match employees profiled hours

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)



select 
   	'Future Dated Leave - will need to be entered manually post migration' as comments
	, * 
from 
	test_stg_advance_leave
	where 
	(ErrorMsg_StartDate <> '' OR ErrorMsg_EndDate <> '') 
	and 
	PG_AllowanceCode = 'ANNL' 
	--order by LegacyEmpID