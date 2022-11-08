
with stg_TL_JobClass_SF_Extract as (
    select
        *
    from
        {{ ref('TL_JobClass_SF_Extract') }}
)

SELECT 
    'Job Class not assigned a paygrade' as comments
    ,* 
FROM 
    stg_TL_JobClass_SF_Extract
WHERE 
    Paygrade NOT LIKE 'L%' 
    AND 
    Paygrade NOT LIKE '%NO%' 
    AND 
    Paygrade NOT LIKE '%BA%' 
    AND 
    Status = 'A'
