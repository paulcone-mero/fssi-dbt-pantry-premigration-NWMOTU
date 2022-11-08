--check mapping unpaid employee

with test_stg_tl_employeeclass as (
    select
        *
    from
        {{ source('masterdatamigration','TL_EmployeeClass')}}
)

SELECT 
    'Mapping - Employee Class' as comments
    , * 
FROM 
    test_stg_tl_employeeclass
where 
    BusUnit = '{{ var('busunit')}}'
