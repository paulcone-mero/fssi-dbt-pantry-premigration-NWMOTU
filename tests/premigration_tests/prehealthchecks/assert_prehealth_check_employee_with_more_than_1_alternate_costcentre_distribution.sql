-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- More than 1 alternate cost centre distribution

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),

    test_perm_prop_costing as (
    select 
        *
    from {{ source('staging','PermanentProportionalCosting') }}

),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
    'Employee with more than 1 alternate cost distribution' as comments
    , A.EmployeeCode
    , COUNT(*) as CNT
    ,'Add to SF as post migration task' AS 'Action Red'
FROM  
    test_perm_prop_costing A
INNER JOIN 
    test_employee B 
ON 
    A.EmployeeCode = B.EmployeeCode
WHERE 
    B.TerminationDate IS NULL
	AND 
    A.CostCentreCode <> B.CostCentreCode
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
GROUP BY 
    A.EmployeeCode
HAVING 
    COUNT(*) > 1