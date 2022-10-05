--check mapping sick leave hours

with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

SELECT 
    DISTINCT 
    'PG - Sick Leave Hours' as comments
    , SLTableCode 
FROM 
    test_stg_employee
WHERE 
    TerminationDate IS NULL
