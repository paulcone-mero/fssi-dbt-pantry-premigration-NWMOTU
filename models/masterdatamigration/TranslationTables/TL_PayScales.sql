--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} 
                (BusUnit, BusUnitName, EmployeeClass, EmploymentType, PayScaleType, PayScaleArea, PayScaleGroup, PayScaleLevel, PaidEmployee, PG_EmpID_Override)
                VALUES 
                      ( '{{ var('busunit')}}', 'NWHOKI', 'Casual', 'Casual', 'NZL/98', 'NZL/98', 'NZL/98/98/Casual', 'NZL/98/98/Casual/00','', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'Permanent Full Time', 'Salaried - Weekly', 'NZL/40', 'NZL/10', 'NZL/10/40/Salaried', 'NZL/10/40/Salaried/00', '', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'Permanent Full Time', 'Wages – Weekly', 'NZL/40', 'NZL/10', 'NZL/10/40/AWARD1', 'NZL/10/40/AWARD1/00', '', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'Permanent Part Time', 'Wages – Weekly', 'NZL/40', 'NZL/10', 'NZL/10/40/AWARD1', 'NZL/10/40/AWARD1/00', '', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'Working Proprietors', 'Salaried - Weekly', 'NZL/40', 'NZL/10', 'NZL/10/40/Salaried', 'NZL/10/40/Salaried/00', '', '1999')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'Working Proprietors', 'Salaried - Weekly', 'NZL/40', 'NZL/10', 'NZL/10/40/Salaried', 'NZL/10/40/Salaried/00', '', '1998')
		
            " 
)
}}

with stg_tl_payscales as (
    select
        *
    from
        {{ source('masterdatamigration','TL_PayScales') }}
)
SELECT 
    * 
FROM 
    stg_tl_payscales
-- where 
--     BusUnit = '{{ var('busunit')}}' 

