-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Employee with 0 profiled hours but not Part Time / Casual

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
    EmployeeCode
    , EmployeeStatusCode
    , 'Profiled hours cannot be zero unless Casual' as comments
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
	AND 
    EmployeeStatusCode NOT IN ('TEMPPART','CASUAL') 
	AND 
    TotalProfiledHours = 0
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