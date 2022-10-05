--check mapping sick leave hours

with test_stg_tl_sickleavehours as (
    select
        *
    from
        {{ source('masterdatamigration','TL_SickLeaveHours')}}
)

SELECT 
    'Mapping - Sick Leave Hours' as comments
    , * 
FROM 
    test_stg_tl_sickleavehours
where 
    BusUnit = '{{ var('busunit')}}'