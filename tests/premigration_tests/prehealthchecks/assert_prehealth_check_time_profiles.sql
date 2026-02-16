-- Data check on time profiles
-- Need to advise payroll if codes other than CASUAL or PROFILED

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    test_altable as (
    select
        *
    from
        {{ source('staging','ALTable') }}
),
    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

select 
    DISTINCT b.ALTableCode, 
    c.Description,
      'Advise Payroll as codes other than CASUAL, CASUAL-08% or PROFILED' as ActionReqd
FROM 
    test_employee b
INNER JOIN 
    test_altable c 
ON 
    b.ALTableCode = c.ALTableCode
WHERE 
    b.TERMINATIONDATE IS NULL
	AND b.ALTableCode LIKE '%CASUAL%' 
    AND b.ALTableCode LIKE '%CASUAL-08%' 
    AND b.ALTableCode <> 'PROFILED'
    AND 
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
