-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- All employees should have an address

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

select 
    PayPeriodCode
    , GETDATE() as currentdate
    , EmployeeCode
    --, '' 
    , 'Employee does not have an address record' as comments1
    , 'Address will be set to the business address' as comments2
    , '0000-Health Checks_Markets_PreMigration' as scriptname
from 
    test_employee b
where 
    TerminationDate is null 
    and 
    address1 is null -- address cannot be null
	AND 
    EmployeeCode NOT LIKE 'LA%' 
    AND 
    PayPeriodCode <> '6' 
    AND 
    EMPLOYEECODE NOT LIKE 'H%'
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
