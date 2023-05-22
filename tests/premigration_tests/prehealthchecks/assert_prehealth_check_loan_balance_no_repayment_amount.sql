-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check Loans map to valid deduction code
-- JIRA 9053 - loan balance but no repayment amount 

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
)

SELECT 
    GETDATE() as CheckDate
    , B.EmployeeCode
    , '' AS 'SF ID'
    , CONCAT('Employee has loan with balance $',B.Balance,' to pay but no repayment amount $',B.RepayAmount) AS 'Observation'
    , 'Data will not be migrated' AS 'Action Taken'
    , '0000-Health_Checks_Markets_PreMigration' as Comment
    , 'JIRA' as Jira
FROM 
   test_employee a
INNER JOIN 
    test_loan b
ON 
    a.EmployeeCode = b.EmployeeCode
WHERE 
    a.TerminationDate IS NULL
AND
    b.BankAccount IS NOT NULL 
AND
    b.Balance > 0 
AND 
    b.RepayAmount = 0
AND 
    b.DeductionCode IS NOT NULL
AND
    b.LoanReasonCode <> 'IRD';

