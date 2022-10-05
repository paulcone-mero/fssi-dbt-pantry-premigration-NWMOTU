-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check spelling on Suburb and City

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

    test_suburb_city as (
    select 
        *
    from {{ source('masterdatamigration','TL_Suburb_City') }}

),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)


SELECT 
    DISTINCT 
    'Check spelling for Suburb / add to TL_Suburb_City' as comments
    ,Address3
FROM 
    test_employee A
WHERE 
    TerminationDate IS NULL  
    AND 
    Address3 IS NOT NULL  
	AND 
    NOT EXISTS 
        (
			SELECT 
                List_Name 
            FROM 
                test_suburb_city B 
			WHERE 
                A.Address3 = B.List_Name
        )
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