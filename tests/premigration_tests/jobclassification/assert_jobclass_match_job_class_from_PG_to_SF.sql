-- Match the job classifications from PG to SF
with stg_JobClass_Compare as (
    select
        *
    from
        {{ ref('JobClass_Compare') }}
),
    stg_JobClass_SF_List_excl_dupl as (
    select
        *
    from
        {{ ref('JobClass_SF_List_excl_dupl') }}
)

SELECT 
    'Position Description cannot be the same as that used by FSSI' as comments
    , A.PositionCode
    , A.PositionDesc
    , B.SF_JobCode
    , PayGrade
    , B.BusUnit
FROM 
    stg_JobClass_Compare A 
INNER JOIN 
    stg_JobClass_SF_List_excl_dupl B
ON 
    A.PositionDesc = B.JobName_Default      
WHERE 
    a.MappedToDesc = '' 
    AND 
    B.BusUnit = 'FSSI' 
    AND 
    B.Paygrade NOT LIKE '%NOPAYGRADE%'