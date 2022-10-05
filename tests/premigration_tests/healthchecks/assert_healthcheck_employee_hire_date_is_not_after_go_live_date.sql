--Check employee hire date is not after go live date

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
),
    test_stg_tl_unpaidemployees as (
    select
        *
    from
        {{ ref('TL_UnpaidEmployees') }}
)


SELECT 
    GETDATE() as currentdate
    , EmployeeCode
    --, ''
    , CONCAT('Profiled Hours: ', TotalProfiledHours, ' Employee Status Code: ', EmployeeStatusCode ,' - Total profiled hours is zero but employee is not casual') as comment1
    , 'Please advise what hours should be' as comment2
	, '0000-Health Checks_Markets_Migration' as script_name
    ,'JIRA' as JIRA
FROM 
    test_stg_employee A 
WHERE 
    TerminationDate IS NULL 
	AND 
    TotalProfiledHours = '0.00' 
    AND 
    EmployeeStatusCode <> 'CASUAL' 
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
	AND 
        NOT EXISTS 
		        (
                    SELECT 
                        PG_EmpID 
                    FROM 
                        test_stg_tl_unpaidemployees B 
                    WHERE 
                        A.EmployeeCode = B.PG_EmpID 
                        AND 
                        B.BusUnit = '{{ var('busunit')}}' 
                )
