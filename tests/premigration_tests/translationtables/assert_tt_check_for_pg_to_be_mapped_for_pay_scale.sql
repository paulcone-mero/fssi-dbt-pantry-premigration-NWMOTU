-- check pay global to be mapped for pay scales

with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

SELECT 
    'PG - to be mapped for Pay Scales' as comments
    , EmployeeStatusCode 
    , PayPeriodCode
    , PayType
    , Count(*) as CNT 
FROM 
    test_stg_employee
WHERE 
    TerminationDate IS NULL
GROUP BY  
    EmployeeStatusCode , PayPeriodCode, PayType