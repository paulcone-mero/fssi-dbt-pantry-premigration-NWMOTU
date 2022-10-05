-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Employee Status
-- Anything found here will need to be added to Work Schedule validation / extract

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
    'If Employee Status Code found, need to add additional check for FULL / PART' as comments
    , EmployeeStatuscode as employee_status_code
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
	AND 
    EmployeeStatusCode NOT LIKE '%PART%' 
    AND 
    EmployeeStatusCode NOT LIKE '%FULL%' 
	AND 
    EmployeeStatusCode not like '%CASUAL%' 
    AND 
    EmployeeStatusCode NOT IN ('WORK.PROP', 'WP','WK.PROP','WORK')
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