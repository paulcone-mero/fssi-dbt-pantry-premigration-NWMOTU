--check for pay global Employee Status Codes


with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
)

SELECT 
    'PG Employee Status Codes' as comments
    , EmployeeStatusCode
    , PayPeriodCode
    , PayType
    , count(*) as CNT 
from 
    test_stg_employee
where 
    TerminationDate is null
	AND 
    EmployeeCode NOT IN ('000669','000670','000672','000680','000803','000808','000920','000925'
		, '000930','00806','015801','015804','015806','015807','015817','015888','027110')
group by 
    EmployeeStatusCode, PayPeriodCode, PayType