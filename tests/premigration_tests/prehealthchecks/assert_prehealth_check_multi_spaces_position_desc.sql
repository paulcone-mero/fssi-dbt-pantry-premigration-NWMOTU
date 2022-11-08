-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check position description does not have multiple spaces

With test_position as (
    select
        *
    from   
        {{ source('staging','position') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)


select 
    'Multiple spaces in position description' as Comments
    , PositionCode
    , Description as posdesc
FROM 
    test_position b
WHERE 
    charindex ('  ',Description) <> 0 
    AND 
    Description not like 'Z%'
    and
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
