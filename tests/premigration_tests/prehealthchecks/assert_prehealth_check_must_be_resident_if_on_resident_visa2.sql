-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Must be Resident if on a Resident Visa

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
    test_employee A
WHERE 
    TerminationDate IS NULL 
    AND 
    (XTYPE = 'Resident'and ResidencyStatus = 'Tax Resident') 
    AND 
    TerminationDate IS NULL
    and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    a.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )