-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Markets only - list of employees who have a Long Service anniversary date
-- Working Proprietors do not have Long Service Anniversary Date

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
    'Check that the working proprietors do not have Long Service Leave' as comments
    , EmployeeCode
    , PositionCode 
    , LSStartDate 
    , EmployeeStatusCode 
FROM 
    test_employee A 
WHERE 
    TerminationDate IS NULL 
    AND 
    lsstartdate is not null 
	AND 
    EmployeeStatusCode IN ('WORK.PROP','WKRP.PROP','WK.PROP','PROP.FULL','PROPFULL', 'WORK')
    and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    a.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )