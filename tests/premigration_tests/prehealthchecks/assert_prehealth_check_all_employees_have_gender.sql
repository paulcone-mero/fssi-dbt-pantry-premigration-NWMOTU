-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check all employees have a Gender of Male or Female
-- Male and Female are valid GENDER codes. If there are any more, these will need to mapped to SF codes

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
    'Invalid gender code' as comments
    , 'Valid options are Female, Male, Unknown, Undeclared, Others' as ActionReqd
    , EmployeeCode
    , Gender 
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    and 
    (gender is null 
    or Gender NOT IN ('Female','Male','Unknown','Undeclared','Others'))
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