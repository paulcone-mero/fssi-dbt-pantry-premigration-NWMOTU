-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- All employees should have an email address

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

SELECT 
    'FYI - Employee does not have personal / work email address - not mandatory' as comments
    , EmployeeCode
    , Firstnames
    , LastName
    , Email
    , WorkEmail
FROM 
    test_employee b
WHERE 
    TerminationDate is null 
    AND 
    Email IS NULL 
    AND 
    WorkEmail IS NULL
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
