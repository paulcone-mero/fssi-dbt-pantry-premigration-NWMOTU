-- Pre migration check
-- Fixed term employees need a contract end date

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

select 
    'Employee is Fixed Term but does not have a contract end date' as Observation,
    'Contract End Date to be added for this employee to PG' as ActionReqd,
    EmployeeCode, 
    EmployeeStatusCode
from 
    test_employee b
where 
    TerminationDate is null 
    and 
    EmployeeStatusCode LIKE '%Fix%' 
    and 
    PlannedTerminationDate IS NULL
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
