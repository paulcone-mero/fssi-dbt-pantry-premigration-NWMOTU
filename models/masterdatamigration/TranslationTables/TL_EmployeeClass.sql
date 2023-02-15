--Employee Class

{{
  config(
    post_hook=
            "
            DELETE {{ this }}  where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_EmploymentStatus, PG_PayPeriodCode, PG_PayType ,SF_EmployeeClass, PG_EmpID_Override)
                VALUES  ( '{{ var('busunit')}}', 'NWASHB', 'FULL','WEEK.T2M', 'Salaried', 'Permanent Full Time', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'FULL','WEEK.T2M', 'Waged', 'Permanent Full Time', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'PART','WEEK.T2M', 'Waged', 'Permanent Part Time', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'PROP.FULL','XWK.T2M', 'Salaried', 'Exec Working Proprietors', '')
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
	