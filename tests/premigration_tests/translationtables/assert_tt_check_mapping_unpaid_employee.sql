--check mapping unpaid employee

with test_stg_tl_unpaidemployees as (
    select
        *
    from
        {{ source('masterdatamigration','TL_UnpaidEmployees')}}
)



SELECT 
    'Mapping - Unpaid Employee' as comments
    , * 
FROM 
    test_stg_tl_unpaidemployees 
WHERE 
    BusUnit = '{{ var('busunit')}}'