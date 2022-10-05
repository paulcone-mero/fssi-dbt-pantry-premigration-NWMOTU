-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check Savings accounts have the Text field populated

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    
    test_permanent_deduction as (
    select
        *
    from
        {{ source('staging','PermanentDeduction') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
    'Savings Account must have the Text field populated - first time this check has been used' as comments
    , A.EmployeeCode
    , A.DeductionCode
    , A.BankReference
    , A.BeginDate
    , A.EndDate 
FROM 
    test_permanent_deduction A
INNER JOIN 
    test_employee B 
ON 
    A.EmployeeCode = B.EmployeeCode
WHERE 
    B.TerminationDate IS NULL	
	AND 
    A.DeductionCode IN ('SAVE','SAVE1','SAVE2','SAVE3','SAVE4','SAVE5','SAVE6') 
	AND 
    (A.Text = '' OR A.Text IS NULL)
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