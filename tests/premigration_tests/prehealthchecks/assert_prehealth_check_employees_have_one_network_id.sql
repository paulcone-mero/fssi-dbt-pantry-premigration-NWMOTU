-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Network ID needs to be unique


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
    'User names need to be unique' as comments
    , EmployeeCode
    , XENETIDCODE 
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    AND 
    CHARINDEX (',',XENETIDCODE,1)  > 0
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