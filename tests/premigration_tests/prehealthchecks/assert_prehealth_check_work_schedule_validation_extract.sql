-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Work Schedule Validation Extract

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
    distinct 
	'Check work schedule exists in SF' as ActionReqd
    , EmployeeStatusCode
    , PayType
    , HoursMonday
    , HoursTuesday
    , HoursWednesday
    , HoursThursday
    , HoursFriday
    , HoursSaturday
    , HoursSunday
    , TotalProfiledHours
    , TotalNonZeroDays
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    and 
    TotalProfiledHours <> 0
	and 
    EmployeeStatusCode NOT IN ('WORK.PROP','WKRP.PROP','WK.PROP','PROP.FULL','PROPFULL','WORK')
--order by EmployeeStatusCode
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