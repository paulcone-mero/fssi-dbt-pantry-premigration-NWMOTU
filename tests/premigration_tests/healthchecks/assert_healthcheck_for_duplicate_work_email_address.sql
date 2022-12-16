-- Check for duplicate email addresses
-- work email address
-- if not unique, list on Run Sheet Extract Notes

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
    'Work email address must be unique' as comments
    ,'Review data in PayGlobal' as ActionReqd
    , workemail
    , count(*) as CNT 
FROM 
    test_stg_employee A
WHERE 
    terminationdate IS NULL 
    AND 
    workemail is not null 
    AND 
    workemail <> '' 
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
group  by 
    workemail 
HAVING 
    COUNT(*) > 1