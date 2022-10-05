-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- If on a student visa, must be classified as non-resident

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
    'Megans version' as comments
    , EmployeeCode
    , LastName
    , FirstNames
    , XTYPE
    , ResidencyStatus
FROM 
    test_employee b
WHERE 
    (XTYPE = 'Resident' AND ResidencyStatus = 'Tax Resident') 
    AND 
    TerminationDate IS NULL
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