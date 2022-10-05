-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check spelling of WAP / Posn descriptions

With test_WAP as (
    select
        *
    from   
        {{ source('staging','WAP') }}
),

    test_employee as (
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
    distinct 
    'Check spelling of position desc' as comments
    , A.positioncode
    , B.Description as posdesc
FROM 
    test_employee A	
INNER JOIN 
    test_WAP B 
ON 
    A.PositionCode = B.PositionCode
WHERE 
    A.TerminationDate IS NULL
    and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    a.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )