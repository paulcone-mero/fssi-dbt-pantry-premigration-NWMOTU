-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check annualised salary similar (ie) RateAmt_52 & Salary are similar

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
    'Amts s/be similar' as comments
    , EmployeeCode
    , PayType
    , RateAmount
    , RateAmount * 52 as RateAmt_52
    , Salary 
    , TotalProfiledHours 
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    AND 
    paytype = 'Salaried' 
	and 
    round((RateAmount * 52),0) <> Salary
--order by 
--    EmployeeCode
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
