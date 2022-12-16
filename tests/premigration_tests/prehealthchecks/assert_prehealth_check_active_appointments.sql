-- Check for employees who have more than one active appointment

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
 
    test_appointment as (
    select
        *
    from
        {{ source('staging','Appointment') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)


SELECT 
    'Employee has more than one active appointment' as 'Issue'
    , a.employeecode
    , count(*) as 'Appt Count'
    , 'Correct in PayGlobal' as ActionReqd
FROM 
    test_employee a
INNER JOIN 
    test_appointment b
on 
    a.EmployeeCode = b.EmployeeCode
where 
    a.TerminationDate IS NULL 
    AND 
    b.active = '1'
	    group by a.employeecode 
        having count(*) > 1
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
