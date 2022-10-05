-- Those which are manually mapped and do not have an SF_JobCode means there is no match on name in production
-- Reset MappedToDesc and MatchOn to ''

with stg_JobClass_Compare as (
    select
        *
    from
        {{ ref('JobClass_Compare')}}
)

SELECT 
    * 
FROM 
    stg_JobClass_Compare 
WHERE 
    MatchedOn = 'Manual' 
    AND 
    SF_JobCode = '' 