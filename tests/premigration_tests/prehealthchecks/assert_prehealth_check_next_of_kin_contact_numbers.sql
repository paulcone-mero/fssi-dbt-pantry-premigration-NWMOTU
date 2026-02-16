-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Check Next Of Kin contact numbers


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
    'Next of Kin Home Phone is not prefixed 03, 04, 06, 07 or 09 and not mobile' as comments1
    , A.EmployeeCode
    , A.HomePhone
    , 'May need to change Next of Kin extract script' as comments2
FROM 
    test_next_of_kin A
INNER JOIN 
    test_employee B 
ON 
    A.EmployeeCode = B.EmployeeCode
WHERE 
    TerminationDate IS NULL
	AND 
    SUBSTRING(A.HomePhone,1,2) NOT IN ('03')
	AND 
    SUBSTRING(A.HomePhone,1,1) NOT IN ('3')
	AND 
    SUBSTRING(A.HomePhone,1,2) NOT IN ('04')
	AND 
    SUBSTRING(A.HomePhone,1,1) NOT IN ('4')
	AND 
    SUBSTRING(A.HomePhone,1,2) NOT IN ('06')
	AND 
    SUBSTRING(A.HomePhone,1,1) NOT IN ('6')
	AND 
    SUBSTRING(A.HomePhone,1,2) NOT IN ('07')
	AND 
    SUBSTRING(A.HomePhone,1,1) NOT IN ('7')
	AND 
    SUBSTRING(A.HomePhone,1,2) NOT IN ('09')
	AND 
    SUBSTRING(A.HomePhone,1,1) NOT IN ('9')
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
			