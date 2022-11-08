-- Strip out the 'R-' FROM code if salaried
with test_stg_dm_workschedules as (
    select
        *
    from
        {{ ref('dm_WorkSchedules') }}
)

SELECT 
    * 
FROM 
    test_stg_dm_workschedules  
WHERE 
    PayType = 'Salaried'
    and
    WSCode = 'R-'