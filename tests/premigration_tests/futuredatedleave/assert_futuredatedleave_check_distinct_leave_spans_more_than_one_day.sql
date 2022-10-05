-- Leave spans more than one day

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

SELECT 
    distinct 
    DateName(dw,PG_LeaveStartDate) as Leave_Start_Date
    , DateName(dw,PG_LeaveEndDate) as Leave_End_Date
FROM 
    [DM_PRE_MIG_CHECKS].dbo.dm_PA2001_Absences_Future_NWBELF_APR21 
WHERE 
    MatchOnProfile = 'Y'	
    AND 
    PG_LeaveStartDate <> PG_LeaveEndDate 