-- Check employee IDS / names correct
with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

SELECT 
    * 
FROM 
    test_stg_employee 
where 
    EmployeeCode in ('99999','021140','017800')