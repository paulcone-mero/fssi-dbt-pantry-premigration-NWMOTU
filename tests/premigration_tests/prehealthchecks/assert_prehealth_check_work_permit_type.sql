-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Type of Work Permit must be Resident, Student, Work, Accompany Spouse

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
     'Type of Work Permit must be Resident, Student, Work, Accompany Spouse' as comments
     , XTYPE as work_permit_type
    , employeecode
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    AND 
    XTYPE NOT IN ('Resident', 'Student','Work', 'Accompany Spouse') 
    AND 
    XTYPE IS NOT NULL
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