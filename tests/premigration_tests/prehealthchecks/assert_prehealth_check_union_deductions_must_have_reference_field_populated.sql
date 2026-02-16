-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check Union Deductions have a bank reference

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
    'Union Deductions must have the Reference field populated' as Observation
    , 'Will default to Initial + Surname' AS 'Action to be taken'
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
    A.DeductionCode IN ('ACCTUNION', 'WINZ', '735')	
	AND 
    (A.BankReference = '' OR A.BankReference IS NULL)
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