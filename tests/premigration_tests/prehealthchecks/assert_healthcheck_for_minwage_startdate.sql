-- Data Cleansing 
-- Log a JIRA for any anomalies and assign to Payroll
-- Make sure to exclude any clocking records for your market
-- Must be an effective start date for a minimum wage

with test_employee as (
    select
        *
    from
        {{ source('staging','employee') }}
),
    test_employee_rate as (
    select
        *
    from
        {{ source('staging','EmployeeRate') }}
),

    test_clocking_records as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

select 
    a.EmployeeCode, a.RateAmount, a.RateCode, b.EffectStartDate, b.EffectEndDate
	FROM test_employee a inner join test_employee_rate b on a.EmployeeCode = b.employeecode
		WHERE
			(a.RateCode = 1 AND a.Terminationdate is Null
				AND b.RateAmount = '{{ var("minwage")}}' AND b.EffectStartDate is null AND b.EffectEndDate IS NULL)
		and not exists ( 
                    select 
                        PG_EmpID_Clock 
                    from 
                        test_clocking_records c 
                    where 
	                    a.employeecode = c.PG_EmpID_Clock 
                        and 
                        BusUnit = '{{ var("busunit")}}'
                )
			