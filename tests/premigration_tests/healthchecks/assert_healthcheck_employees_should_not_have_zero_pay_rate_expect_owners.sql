-- Employees should not have a zero pay rate (unless the owner)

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
    , CONCAT ('Employee has zero pay rate. Start Date = ', startdate, '. Status Code = ', EmployeeStatusCode, '. Rate Amt = ', rateamount) as comment1
	, 'FYI' as comment2
    , '0000-Health Checks_Markets_Migration' as script_name
    , 'JIRA' as JIRA
FROM 
    test_stg_employee A 
WHERE 
    RateAmount = '0' 
    AND 
    TerminationDate IS NULL 
    AND 
    StartDate < cast('{{ var('DM_GoLive_Start')}}' as date)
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
		;