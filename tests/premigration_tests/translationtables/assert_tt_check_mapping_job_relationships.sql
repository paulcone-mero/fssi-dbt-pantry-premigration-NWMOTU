--check mapping division head

with test_stg_tl_divnhead as (
    select
        *
    from
        {{ source('masterdatamigration','TL_DivnHead')}}
)

SELECT 
    'Mapping - Job Relationships' as comments
    , * 
FROM 
    test_stg_tl_divnhead 
WHERE 
    Divn_BusUnit = '{{ var('busunit')}}'
