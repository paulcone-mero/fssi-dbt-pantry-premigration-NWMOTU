-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Email address cannot include spaces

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
    'Email address cannot include spaces ' as comments
    , EmployeeCode
    , Email
    , WorkEmail
    , CHARINDEX(' ',RTRIM(email),1) as personal_email
    , CHARINDEX(' ',RTRIM(WorkEmail)) as work_email
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL
	AND 
    (CHARINDEX(' ',RTRIM(email),1) > 0 or CHARINDEX(' ',RTRIM(WorkEmail),1) > 0 )  
    AND 
    WorkEmail IS NOT NULL 
    AND 
    Email IS NOT NULL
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

