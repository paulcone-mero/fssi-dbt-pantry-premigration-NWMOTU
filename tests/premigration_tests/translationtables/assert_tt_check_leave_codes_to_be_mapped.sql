--check mapping leave codes

with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),
    test_stg_al_table as (
    select
        *
    from
        {{ source('staging','ALTable')}}
)

SELECT 
    DISTINCT 
    a.ALTableCode
    , B.Description 
FROM 
    test_stg_employee A 
INNER JOIN 
    test_stg_al_table B 
ON 
    A.ALTableCode = B.ALTableCode
WHERE 
    A.TerminationDate IS NULL