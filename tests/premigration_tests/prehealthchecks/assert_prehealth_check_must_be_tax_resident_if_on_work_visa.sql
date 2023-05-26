--26/05/2023 (AB) new test, if on a work visa, must be classified as tax-resident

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
    'Must be Tax Resident if on a Work Visa' as comments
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
    ResidencyStatus <> 'Tax Resident' 
    AND 
    XTYPE = 'Work' 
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