-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Type of Work Permit must be Resident, Student or Work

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
    -- DISTINCT 
    'Other Visa Details recorded in PG' as comments
    , 'Other Visa Details will not be migrated' as ActionTaken
    , EmployeeCode
    , XOTHER as OtherVisaDetails
    , WorkPermitNumber
    , CONVERT(VARCHAR,WorkPermitIssueDate,103) as WorkPermitIssueDate
    , CONVERT(VARCHAR, WorkPermitExpiryDate,103) as WorkPermitExpiryDate
    , ResidencyStatus
    , XTYPE as WorkPermitType
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    AND 
    XOTHER NOT IN ('Resident', 'Student','Work','Accompany Spouse','Working Holiday') 
    AND 
    XOTHER IS NOT NULL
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