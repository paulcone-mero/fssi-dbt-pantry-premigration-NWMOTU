-- All employees must have accrued leave (exclude unpaid employees) or owners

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
    EmployeeCode
    --, ''
    , 'FYI - AL Accrued is zero' as comments
FROM 
    test_stg_employee A
WHERE 
    TerminationDate IS NULL 
    AND ALAccrued = 0 
    AND TerminationDate IS NULL 
    AND A.EmployeeStatusCode NOT IN ('WORK.PROP','CASUAL')
    AND StartDate < cast('{{ var('DM_GoLive_Start')}}' as date)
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
