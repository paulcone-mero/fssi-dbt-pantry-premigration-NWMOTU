--Employee Class

{{
  config(
    post_hook=
            "
            DELETE {{ this }}  where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_EmploymentStatus, PG_PayPeriodCode, PG_PayType ,SF_EmployeeClass, PG_EmpID_Override)
                VALUES  ( '{{ var('busunit')}}','NWHOKI', 'CASUAL','WEEK.T2M', 'Waged', 'Casual', '')
                    , ( '{{ var('busunit')}}', 'NWHOKI', 'FULL','WEEK.T2M', 'Salaried', 'Permanent Full Time', '')
                    , ( '{{ var('busunit')}}',  'NWHOKI', 'FULL','WEEK.T2M', 'Waged', 'Permanent Full Time', '')
                    , ( '{{ var('busunit')}}', 'NWHOKI', 'PART','WEEK.T2M', 'Waged', 'Permanent Part Time', '')
                    , ( '{{ var('busunit')}}', 'NWHOKI', 'PROP.FULL','WEEK.T2M', 'Salaried', 'Working Proprietors', '1999') -- Brent Prue
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'PROP.FULL','WEEK.T2M', 'Salaried', 'Working Proprietors', '1998') -- Nicola Prue
                    ;

            " 
)
}}

with stg_tl_employeeclass as (
    select
        *
    from
        {{ source('masterdatamigration','TL_EmployeeClass') }}
)

SELECT 
    * 
FROM 
    stg_tl_employeeclass
-- where 
--     BusUnit = '{{ var('busunit')}}'
	