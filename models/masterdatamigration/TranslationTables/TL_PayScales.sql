--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} 
                (BusUnit, BusUnitName, EmployeeClass, EmploymentType, PayScaleType, PayScaleArea, PayScaleGroup, PayScaleLevel, PaidEmployee, PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWBELF', 'Permanent Full Time', 'Waged', 'NZL/34', 'NZL/10', 'NZL/10/34/AWARD1', 'NZL/10/34/AWARD1/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWBELF', 'Permanent Part Time', 'Waged', 'NZL/34', 'NZL/10', 'NZL/10/34/AWARD1', 'NZL/10/34/AWARD1/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWBELF', 'Permanent Full Time', 'Salaried', 'NZL/34', 'NZL/10', 'NZL/10/34/Salaried', 'NZL/10/34/Salaried/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWBELF', 'Permanent Part Time', 'Salaried', 'NZL/34', 'NZL/10', 'NZL/10/34/Salaried', 'NZL/10/34/Salaried/00', '', '')
            --		 , ( '{{ var('busunit')}}', 'NWBELF', 'Executive Permanent PT', 'Salaried - Weekly', 'NZL/34', 'NZL/10', 'NZL/10/34/Salaried', 'NZL/10/34/Salaried/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWBELF', 'Casual', 'Waged', 'NZL/98', 'NZL/98', 'NZL/98/98/Casual', 'NZL/98/98/Casual/00','', '')
                    ;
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

