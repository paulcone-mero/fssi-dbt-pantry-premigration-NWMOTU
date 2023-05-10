-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- If Part time / Casual, profiled hours must be <= 30 hours. 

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
    , TotalProfiledHours
    , 'Employee has profiled hours < 30 but is not PART time or CASUAL' as comments
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL
	AND 
    EmployeeStatusCode NOT IN ('PART','CASUAL','PROPPART','PROP.PART') 
    AND 
    TotalProfiledHours < 30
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