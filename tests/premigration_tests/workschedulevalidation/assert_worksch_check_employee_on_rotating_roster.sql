-- List the employees with rotating roster work schedules

with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
)
SELECT 
    'Employee on rotating roster' as comments
    , * 
FROM 
    test_stg_dm_workschedules 
WHERE 
    WSCODE LIKE 'RX%' OR WSCODE LIKE 'Y%' 
    --ORDER BY PG_EMPID;
