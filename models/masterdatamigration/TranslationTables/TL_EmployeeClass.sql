--Employee Class

{{
  config(
    post_hook=
            "
            DELETE {{ this }}  where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_EmploymentStatus, PG_PayPeriodCode, PG_PayType ,SF_EmployeeClass, PG_EmpID_Override)
                VALUES  ( '{{ var('busunit')}}', 'NWMOTU', 'CASUAL',    'WEEK.T2M',     'Waged',    'Casual',                   '') 
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'FULL',      'WEEK.T2M',     'Waged',    'Permanent Full Time',      '')
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'FULL',      'XWK.T2M',      'Salaried', 'Executive Permanent FT',   '')
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'FULL',      'XWK.T2M',      'Waged',    'Executive Permanent FT',   '')
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'PART',      'WEEK.T2M',     'Waged',    'Permanent Part Time',      '')
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'WORK.PROP', 'XWK.T2M',      'Salaried', 'Executive',                '99010')
                    ,   ( '{{ var('busunit')}}', 'NWMOTU', 'WORK.PROP', 'XWK.T2M',      'Salaried', 'Executive',                '99011')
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
	