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
    'Parental Leave hours (XPLAVGHRS) does not match profiled hours' as comments
    , EmployeeCode
    , TotalProfiledHours
    , RateAmount
    , ParentLeave
    , ParentLvStartDate
    , ParentLvEndDate
    , 'Post migration task' AS 'Action Required'
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL
	AND 
    ParentLeave = '1'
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