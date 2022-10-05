-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Identify Employees on a Rotating Work Schedule.  
-- Purpose:	To Identify Any Employees On a Rotating Work Schedules.
-- Action: If there are any employees identified, Create Jira to get details from Megan on their work hours for the Period Zero and Go Live Dates..


with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
 
    test_employee_time_band_override as (
    select
        *
    from
        {{ source('staging','EmployeeTimebandOverride') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)


SELECT 
    DISTINCT 
    E.EmployeeCode
    , E.FirstNames
    , E.LastName  
FROM 
    test_employee_time_band_override O
INNER JOIN 
    test_employee E  
on 
    O.EmployeeCode = E.EmployeeCode
where 
    E.TerminationDate IS NULL 
    AND 
    O.Frequency <> '7'
	AND (O.EffectEndDate IS NULL OR O.EffectEndDate >= GetDate())
--order by employeecode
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
