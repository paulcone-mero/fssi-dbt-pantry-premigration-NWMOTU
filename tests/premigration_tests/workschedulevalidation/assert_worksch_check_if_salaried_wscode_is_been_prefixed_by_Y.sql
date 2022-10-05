-- If salaried, code prefix is Y instead of no prefix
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
    B.PayType = 'Salaried' 
    and 
    substring(wscode,1,1) <> 'Y'
    AND 
    (A.EffectEndDate IS NULL OR EffectEndDate >= '{{ var('DM_GoLive_Start')}}') 
