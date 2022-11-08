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

SELECT 
    'Must be Non-Resident if on a Student Visa' as comments
    , EmployeeCode
    , XTYPE
    , ResidencyStatus
    , XINTERIM
FROM 
    test_employee A
WHERE 
    TerminationDate IS NULL
	AND 
    (WorkPermitNumber IS NOT NULL OR WorkPermitIssueDate IS NOT NULL or WorkPermitExpiryDate is not null)
	AND 
    ResidencyStatus = 'Resident' 
    AND 
    XTYPE = 'Student' 
    AND 
    XINTERIM = '0'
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