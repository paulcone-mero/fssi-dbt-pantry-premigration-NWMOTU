-- Update Employee with work schedule code for rotating rosters - Code RX (waged) Y (salaried) ***
-- Assumption is that if an employee has a timeband override, then the ARE on a rotating roster. The match of hours work will not be checked against the profiled hours
-- If waged, code prefix is RX instead of R

with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
),
    test_stg_employeetimebandoverride as (
    select
        *
    from
        {{ source('staging','EmployeeTimebandOverride') }}
)
select
    *
from 
    test_stg_employeetimebandoverride A 
INNER JOIN 
    test_stg_dm_workschedules B 
ON 
    A.EmployeeCode = B.PG_EmpID
WHERE 
    Frequency > '7' 
    AND 
        ReasonCode IS NULL 
    AND 
        B.PayType = 'Waged' 
    and 
        WScode = 'RX'
    AND 
        (A.EffectEndDate IS NULL OR EffectEndDate >= '{{ var('DM_GoLive_Start')}}') 
