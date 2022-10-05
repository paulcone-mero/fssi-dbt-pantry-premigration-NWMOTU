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

SELECT 
    'Must be Resident if on a Resident Visa' as comments
    , EmployeeCode
    , XTYPE
    , ResidencyStatus
    , XINTERIM
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL
	AND 
    (WorkPermitNumber IS NOT NULL or WorkPermitIssueDate IS NOT NULL or WorkPermitExpiryDate is not null)
	AND 
    ResidencyStatus <> 'Resident' 
    AND 
    XTYPE = 'Resident' 
    AND 
    XINTERIM = '0'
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