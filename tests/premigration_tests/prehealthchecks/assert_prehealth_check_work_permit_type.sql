-- 07/06/2023 (AB) #9211 Include Accompanying Spouse as valid option

-- Type of Work Permit must be Resident, Student, Work, Accompany Spouse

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
     'Type of Work Permit must be Resident, Student, Work, Accompany Spouse' as comments
     , XTYPE as work_permit_type
    , employeecode
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
AND 
-- #9211 - Include Accompanying Spouse as valid option
    (
        XTYPE NOT IN ('Resident', 'Student','Work', 'Accompany Spouse','Accompanying Spouse','Working Holiday') 
	OR 
	    (XTYPE IS NULL AND XOTHER IS NOT NULL)
    )
AND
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