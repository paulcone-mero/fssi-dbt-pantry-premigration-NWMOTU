-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Identify Where Leave Table does not match Employee Type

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

select 
    'Check Leave Table matches Employee Type' as comments
    , ALTableCode
    , EmployeeStatusCode
    , Count(*) as CNT
FROM 
    test_employee b
WHERE 
    TERMINATIONDATE IS NULL
	AND 
    ((ALTableCode LIKE '%CAS%' AND EmployeeStatusCode NOT LIKE '%CAS%') OR (ALTableCode NOT LIKE '%CAS%' AND EmployeeStatusCode LIKE '%CAS%') )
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
GROUP BY 
    ALTableCode,EmployeeStatusCode