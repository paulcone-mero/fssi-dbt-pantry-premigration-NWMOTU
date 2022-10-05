-- Employees with unmatched work schedules
-- Missing Work Schedules
with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
)
SELECT 
    'UNMATCHED WORK SCHEDULES BY EMPLOYEE' as comments
    , * 
FROM 
    test_stg_dm_workschedules 
WHERE 
    SF_ExtCode = '' 
    --ORDER BY PG_EmpID;
