--check mapping employment type

with test_stg_tl_employmenttype as (
    select
        *
    from
        {{ source('masterdatamigration','TL_EmploymentType')}}
)

SELECT 
    'Mapping - Employment Type' as comments
    , * 
FROM 
    test_stg_tl_employmenttype
where 
    BusUnit = '{{ var('busunit')}}'
