-- Check the units
-- Should only be Days and Hours

with test_stg_advance_leave as (
    select
        *
    from
        {{ ref('dm_PA2001_Absences_Future') }}
)

 
SELECT 
    DISTINCT 
    'TypeOfUnits should only be Days or Hours' as comments
    , TypeOfUnits 
FROM  
    test_stg_advance_leave 
WHERE
    TypeOfUnits not in ('Days','Hours')