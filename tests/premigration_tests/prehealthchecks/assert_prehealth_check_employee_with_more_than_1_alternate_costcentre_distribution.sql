-- 26/05/2023 (AB) #9173 check for more than 6 alternate cost centres
-- Alternate cost centre extract script will need to be adjusted
-- Data Cleansing 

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
    'Employee with more than 6 alternate cost distributions' as comments
    , A.EmployeeCode
    , COUNT(*) as CNT
    ,'Will need to adjust alternate cost centre extract script' AS 'Action Red'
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
    COUNT(*) > 6 -- #9173