--Email address must be unique - this employee has work email address of viv.gifkins@paknsave-si.co.nz'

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
    , employeecode
    --, ''
    , 'Email address must be unique - this employee has work email address of viv.gifkins@paknsave-si.co.nz' as comment1
	, 'Work email address will not be migrated' as comment2
    ,'0000-Health Checks_Markets_Migration' as script_name
    , Firstnames
    , LastName
 FROM 
    test_stg_employee A 
WHERE 
    workemail = 'viv.gifkins@paknsave-si.co.nz'
	AND 
    A.TerminationDate IS NULL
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
