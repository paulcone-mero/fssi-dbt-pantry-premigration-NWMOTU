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
    A.EmployeeCode
    --, ''
    , Concat('Alternate rates SET to start AFTER go live date. Start date = ', CONVERT(VARCHAR,EffectStartDate,103)) as comments
	, 'Rates not migrated - will need to be entered manually into SF post migration' as ActionReqd
FROM 
    test_stg_tl_employeerate A 
INNER JOIN 
    test_stg_employee B
ON 
    A.EmployeeCode = b.EmployeeCode
WHERE  
    EffectStartDate >= cast('{{ var('DM_GoLive_Start')}}' as date)
	AND 
    A.RateCode <> '1'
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
                    
