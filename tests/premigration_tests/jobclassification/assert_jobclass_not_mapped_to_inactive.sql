
with stg_JobClass_Compare as (
    select
        *
    from
        {{ ref('JobClass_Compare')}}
),
    stg_JobClass_SF_List_excl_dupl as (
    select
        *
    from
        {{ ref('JobClass_SF_List_excl_dupl') }}
)

SELECT 
    'Cannot map to a JobClass which is not Active;'as comments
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
    and A.SF_JobCode = B.SF_JobCode    
WHERE 
    B.Status <> 'A'
