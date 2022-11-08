-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Next of Kin - check standard picklist

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    test_next_of_kin as (
    select
        *
    from
        {{ source('staging','NextOfKin') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)
    
SELECT 
    A.EmployeeCode
    --, ''
    , 'RelationType is not in standarad picklist: Spouse,Other,Father,Mother,Grandparent,Partner,Brother,Sister,Daughter,Son' as comments
FROM 
    test_next_of_kin A 
INNER JOIN 
    test_employee B 
ON 
    A.EmployeeCode = B.EmployeeCode
WHERE 
    A.RelationType  NOT IN ('Spouse','Other','Father','Mother','Grandparent','Partner','Brother','Sister','Daughter','Son') 
    and 
    B.TerminationDate IS NULL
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