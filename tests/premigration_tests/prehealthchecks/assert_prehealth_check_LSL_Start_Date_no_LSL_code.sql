-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check for employees which have a LSL Start Date but no LSL code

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
    LSStartDate
    , LSTableCode
    , EmployeeCode
    , FirstNames
    , LastName
    -- , Concat(FirstNames,' ',LastName)
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    and 
    LSStartDate IS NOT NULL 
    and 
    (LSTableCode IS NULL OR LSTableCode = '')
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