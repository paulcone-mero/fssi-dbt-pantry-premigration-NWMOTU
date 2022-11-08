--Alternate hourly rate codes SET to start AFTER Go Live 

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
    test_stg_tl_employeerate as (
    select
        *
    from
        {{ source('staging','EmployeeRate') }}
)


SELECT 
    GETDATE() as currentdate
    , A.EmployeeCode
    --, ''
    , Concat('Alternate rates SET to start AFTER go live date. Start date = ', CONVERT(VARCHAR,EffectStartDate,103)) as comment1
	, 'Rates not migrated - will need to be entered manually into SF' as comment2
    , '0000-Health Checks_Markets_Migration' as script_name
    , 'JIRA' as JIRA
FROM 
    test_stg_tl_employeerate A 
INNER JOIN 
    test_stg_employee B
ON 
    A.EmployeeCode = b.EmployeeCode
WHERE  
    EffectStartDate >= cast('{{ var('DM_GoLive_Start')}}' as date)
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
                    
