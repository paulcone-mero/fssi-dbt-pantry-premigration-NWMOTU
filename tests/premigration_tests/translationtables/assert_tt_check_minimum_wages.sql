--check minimum wages

with test_stg_tl_minwage as (
    select
        *
    from
        {{ source('masterdatamigration','TL_MinWage')}}
)
SELECT 
    'Mapping - Minimum Wage' as comments
    , * 
FROM 
    test_stg_tl_minwage