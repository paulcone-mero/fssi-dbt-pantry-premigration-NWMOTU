-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check all employees have a valid Position / WAP code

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
    'Invalid Position / WAP code' as comments
    , EmployeeCode
    , PositionCode 
FROM 
    test_employee E
WHERE 
    TerminationDate IS NULL
AND 
    NOT EXISTS
		(   SELECT 
                PositionCode 
            FROM 
                test_WAP W
			WHERE 
                E.PositionCode = W.PositionCode 
            AND 
                W.Description NOT LIKE 'z%' 
            AND 
                W.WAPcode NOT LIKE '%8[%]%'
        )
and
	not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    e.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )