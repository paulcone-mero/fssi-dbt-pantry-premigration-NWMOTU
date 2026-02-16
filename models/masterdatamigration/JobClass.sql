


with stg_jobclass_compare as (
    select
        *
    from
        {{ ref('JobClass_Compare') }}
)

SELECT 
    * 
FROM 
    stg_jobclass_compare