--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} 
                (BusUnit, BusUnitName, EmployeeClass, EmploymentType, PayScaleType, PayScaleArea, PayScaleGroup, PayScaleLevel, PaidEmployee, PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWASHB', 'Permanent Full Time', 'Salaried - Weekly', 'NZL/28', 'NZL/10', 'NZL/10/28/Salaried', 'NZL/10/28/Salaried/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'Permanent Full Time', 'Wages – Weekly', 'NZL/28', 'NZL/10', 'NZL/10/28/AWARD1', 'NZL/10/28/AWARD1/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'Permanent Part Time', 'Wages – Weekly', 'NZL/28', 'NZL/10', 'NZL/10/28/AWARD1', 'NZL/10/28/AWARD1/00', '', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'Exec Working Proprietors', 'Salaried - Weekly', 'NZL/28', 'NZL/10', 'NZL/10/28/Salaried', 'NZL/10/28/Salaried/00', '', '99007')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'Exec Working Proprietors', 'Salaried - Weekly', 'NZL/28', 'NZL/10', 'NZL/10/28/Salaried', 'NZL/10/28/Salaried/00', '', '99008')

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

