--check for pay global Employee Status Codes


with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
    'PG Employee Status Codes' as comments
    , EmployeeStatusCode
    , PayPeriodCode
    , PayType
    , count(*) as CNT 
from 
    test_stg_employee b
where 
    TerminationDate is null
and
not exists ( 
             select 
                PG_EmpID_Clock 
                 from 
                    test_clocking_records c 
                 where 
                    b.employeecode = c.PG_EmpID_Clock 
                    and 
                    BusUnit = '{{ var("busunit")}}'
                )
group by 
    EmployeeStatusCode, PayPeriodCode, PayType