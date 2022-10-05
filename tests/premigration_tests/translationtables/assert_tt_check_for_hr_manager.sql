--check for HR manager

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
WHERE 
    FirstNames LIKE '%Carmel%' 
    AND 
    LastName = 'Kennedy'