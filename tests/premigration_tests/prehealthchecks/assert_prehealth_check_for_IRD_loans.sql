-- 2/05/2023  (AB) #9073 - correct records being selected


with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),
    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
),
    test_stg_loan as (
    select
        *
    from
        {{ source('staging','Loan')}}
)

select 
    A.EmployeeCode
    , CONCAT('Employee has IRD Loan. Loan Reason Code = ', B.LoanReasonCode, '. Deduction Code = '
        ,B.DeductionCode, '. Repayment Amount = $', B.RepayAmount, '. Balance = $', B.Balance)
        as 'Issue'
    , 'Need investigation. IRD Loans are not migrated' as 'Action Reqd'
from 
    test_stg_employee a INNER JOIN test_stg_loan b
	ON a.EmployeeCode = b.EmployeeCode
where
    a.TerminationDate IS NULL 
and 
    B.REPAYAMOUNT <> 0.00 
and 
    B.BALANCE <> 0 
and 
    B.LoanReasonCode = 'IRD' 
and 
    B.DeductionCode is not null 
and 
    B.BankAccount <> ''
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