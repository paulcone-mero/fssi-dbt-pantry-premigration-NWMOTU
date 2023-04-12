-- Check each employee has an active appointment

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
    'Employee does not have an active appointment' as 'Issue'
    , a.employeecode
    , 'Correct in PayGlobal' as ActionReqd
FROM 
    test_employee a
INNER JOIN 
    test_appointment b
on 
    a.EmployeeCode = b.EmployeeCode
where 
    a.TerminationDate IS NULL 
AND NOT EXISTS 
    (SELECT  
        PG_EmpID_Clock 
    FROM 
        test_clocking_records c 
    WHERE 
	    a.employeecode = c.PG_EmpID_Clock 
    and 
       BusUnit = '{{ var("busunit")}}'
                )
