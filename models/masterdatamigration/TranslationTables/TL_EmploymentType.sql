--EmploymentType

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_PayPeriodCode, PG_PayType, SF_EmploymentType, PayGroup_DM, PayGroup_GoLive, PayFreq
                , PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWMOTU', 'WEEK.T2M',   'Waged',    'Casual',               'IS', 'ZO', 'WK', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'WEEK.T2M',   'Salaried', 'Salaried - Weekly',    'IS', 'ZO', 'WK', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'WEEK.T2M',   'Waged',    'Wages – Weekly',       'IS', 'ZO', 'WK', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'XWK.T2M',    'Salaried', 'Salaried - Weekly',    'IT', 'ZP', 'WK', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'XWK.T2M',    'Waged',    'Wages – Weekly',       'IT', 'ZP', 'WK', '')
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', 'XWK.T2M',    'Salaried', 'Salaried - Weekly',    'IT', 'ZP', 'WK', '99010')
		            ,  ( '{{ var('busunit')}}', 'NWMOTU', 'XWK.T2M',    'Salaried', 'Salaried - Weekly',    'IT', 'ZP', 'WK', '99011')
            ;

            " 
)
}}

with stg_tl_employmenttype as (
    select
        *
    from
        {{ source('masterdatamigration','TL_EmploymentType') }}
)

SELECT 
    * 
FROM 
    stg_tl_employmenttype
-- where 
--     BusUnit = '{{ var('busunit')}}'
