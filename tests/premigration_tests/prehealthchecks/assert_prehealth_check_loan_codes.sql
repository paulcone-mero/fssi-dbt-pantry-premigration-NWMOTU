-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check Loans map to valid deduction code

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

    test_loan as (
    select
        *
    from
        {{ source('staging','Loan') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
),

    stg_deductions_ec_sap_src as (
    select
        *
    from
        {{ ref('Deductions_EC_SAP_Src') }}
)

SELECT DISTINCT 
    'Loan not in standard dedn list' as comments
    , A.EmployeeCode
    , B.DeductionCode AS 'Loan / Dedn Code' 
    , 'This information will not be migrated' as ActionTaken
FROM 
   test_employee a
INNER JOIN 
    test_loan b
ON 
    a.EmployeeCode = b.EmployeeCode
WHERE 
    a.TerminationDate IS NULL
AND
    b.DeductionCode IS NOT NULL 
AND 
    b.DeductionCode <> '730' -- uniform
AND 
    b.BALANCE <> 0 -- #8866
AND
    NOT EXISTS (
                SELECT 
                    c.DeductionCode 
                from 
                    stg_deductions_ec_sap_src c
                WHERE 
                    b.DeductionCode = c.DeductionCode
                ) 
and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records d
                    where 
	                    a.employeecode = d.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )
