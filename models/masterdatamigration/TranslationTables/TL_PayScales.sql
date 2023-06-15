--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} 
                (BusUnit, BusUnitName, EmployeeClass, EmploymentType, PayScaleType, PayScaleArea, PayScaleGroup, PayScaleLevel, PaidEmployee, PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWMOTU', 'Casual',                  'Casual',              'NZL/98', 'NZL/98', 'NZL/98/98/Casual',     'NZL/98/98/Casual/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Permanent Full Time',     'Salaried - Weekly',   'NZL/28', 'NZL/47', 'NZL/10/47/Salaried',   'NZL/10/47/Salaried/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Permanent Full Time',     'Wages – Weekly',      'NZL/28', 'NZL/47', 'NZL/10/47/AWARD1',     'NZL/10/47/AWARD1/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Permanent Full Time',     'Salaried - Weekly',   'NZL/28', 'NZL/47', 'NZL/10/47/Salaried',   'NZL/10/47/Salaried/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Permanent Part Time',     'Wages – Weekly',      'NZL/28', 'NZL/47', 'NZL/10/47/AWARD1',     'NZL/10/47/AWARD1/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Executive Permanent FT',  'Salaried - Weekly',   'NZL/28', 'NZL/47', 'NZL/10/47/Salaried',   'NZL/10/47/Salaried/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Executive Permanent FT',  'Wages – Weekly',      'NZL/28', 'NZL/47', 'NZL/10/47/AWARD1',     'NZL/10/47/AWARD1/00', '', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Executive',               'Salaried - Weekly',   'NZL/28', 'NZL/96', 'NZL/96/96/NOPS',       'NZL/96/96/NOPS/00', '', '99010')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'Executive',               'Salaried - Weekly',   'NZL/28', 'NZL/96', 'NZL/96/96/NOPS',       'NZL/96/96/NOPS/00', '', '99011')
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

