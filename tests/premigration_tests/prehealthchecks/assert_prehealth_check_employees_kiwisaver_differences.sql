-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- KiwiSaver YTD - if any differences found, will need to discuss with Payroll which field to use for YTD
-- Payroll have advised that there are two fields for each YTD KiwSaver fields for Employee and Employer. 
-- If these are different, then need to discuss with Payroll and need to validate which field the KiwiSaver extracts should use.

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

SELECT 
    'KS YTD should be the same' as comments
    , * 
FROM 
    test_employee b
WHERE 
    TerminationDate IS NULL 
    AND 
    YTDEmployeeSuper <> YTDKiwiSaverEmployeeSuper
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