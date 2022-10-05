--check for pay global employee not paid

with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)


select 
    'PG - Employee not paid' as comments
    , EmployeeStatusCode as Employee_Status_Code
    , * 
from 
    test_stg_employee
WHERE 
    TerminationDate IS NULL 
    AND 
    Salary = 0 
    AND 
    RateAmount = 0 
    AND 
    TerminationDate IS NULL
	AND 
    EmployeeStatusCode NOT IN ('CASUAL')