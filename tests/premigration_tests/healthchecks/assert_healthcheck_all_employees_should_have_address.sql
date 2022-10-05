with test_stg_employee as (
    select
        *
    from
        {{ source('staging','employee')}}
),
    test_stg_tl_clockingrecords as (
    select
        *
    from
        {{ ref('TL_ClockingRecords') }}
)

SELECT 
    GETDATE() as currentdate
    , EmployeeCode
    --, ''
    , 'Employee has no address' as comment1
    ,'Address will default to the business address' as comment2
    , '0000-Health Checks_Markets_Migration' as script_name
    , 'JIRA' as JIRA
FROM 
    test_stg_employee A
WHERE 
    TerminationDate IS NULL 
    AND address1 IS NULL -- address cannot be null
	AND 
    NOT EXISTS 
			(
                SELECT 
                    PG_EmpID_Clock 
                FROM 
                    test_stg_tl_clockingrecords B 
                WHERE 
                    A.EmployeeCode = B.PG_EmpID_Clock 
                    AND 
                    B.BusUnit = '{{ var('busunit')}}'
            )
