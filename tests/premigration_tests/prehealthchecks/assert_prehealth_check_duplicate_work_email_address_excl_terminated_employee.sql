-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check for duplicate email addresses  #5472 Exclude Terminated Employees.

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
    workemail
    , count(*) as CNT 
FROM 
    test_employee A
WHERE 
    terminationdate IS NULL 
    AND 
    workemail is not null 
    AND 
    workemail <> '' 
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
group by 
    workemail 
HAVING 
    COUNT(*) > 1