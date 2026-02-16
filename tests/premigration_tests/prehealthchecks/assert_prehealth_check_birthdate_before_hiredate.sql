-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Birth Date must be before Hire Date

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
    'BirthDate must be before HireDate' as comments
    , EmployeeCode
    , StartDate
    , BirthDate
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL
AND 
    CONVERT(VARCHAR, STARTDATE,112) < CONVERT(VARCHAR, BirthDate,112)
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