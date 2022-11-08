-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Post codes must be 4 chrs

with test_employee as (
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


select 
    PostCode
    , GETDATE() as currentdate
    , EmployeeCode
    --, ''
    , 'Postcode must be 4 chrs' as comments1
    , 'Correct data in PG database' as comments2
    , '0000-Health Checks_Markets_PreMigration' as scriptname
    , 'JIRA' as jiranumber
from 
    test_employee b
where 
    TerminationDate is null 
	AND 
    EmployeeCode NOT LIKE 'LA%' 
    AND 
    (len(postcode) < 4 OR LEN(Postcode) > 4)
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