-- checking if the WORK.PROP time are the owners

with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

select 
    'PG Working Proprietors' as comments
    -- , EmployeeStatusCode
    -- , EmployeeCode
    -- , PayPeriodCode
    -- , PayType
    , * 
from 
    test_stg_employee
where 
    TerminationDate is null
	and 
    EmployeeStatusCode IN ('WK.PROP','WORK.PROP','WORK.PROPP','WKRP.PROP','PROPFULL')   