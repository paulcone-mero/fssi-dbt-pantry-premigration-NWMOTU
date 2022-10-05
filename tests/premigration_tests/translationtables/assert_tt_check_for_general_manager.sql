--check for general manager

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
    FirstNames LIKE '%Phillip%' 
    AND 
    LastName = 'Blackburn'