-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Employee.ALAdvance <> EmployeeHistory.ALAdvance
-- Create Jira if any records found needs to be fixed for the Cutover


with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    test_employee_history as (
    select
        *
    from
        {{ source('staging','EmployeeHistory') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
    'Employee.ALAdvance <> EmployeeHistory.ALAdvance' as comments1
    , e.EmployeeCode
    , e.ALAdvance AS EmployeeALAdvance
    , h.PaySequence
    , H.ALAdvance AS HistoryALAdvance
    , 'Needs to be corrected pre migration' as comments2
FROM 
    test_employee e 
INNER JOIN 
    test_employee_history h
ON 
    e.EmployeeCode = h.EmployeeCode 
WHERE 
    e.TerminationDate is null
	and 
    h.PaySequence = (SELECT MAX(PaySequence) FROM test_employee_history WHERE EmployeeCode = e.EmployeeCode)
	AND 
    E.ALAdvance <> H.ALAdvance
--ORDER BY E.EmployeeCode
    and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    e.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )
