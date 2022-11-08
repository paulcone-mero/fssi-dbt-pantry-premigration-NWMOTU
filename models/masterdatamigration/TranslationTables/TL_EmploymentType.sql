--EmploymentType

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_PayPeriodCode, PG_PayType, SF_EmploymentType, PayGroup_DM, PayGroup_GoLive, PayFreq
                , PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWASHB', 'WEEK.T2M','Waged', 'Wages – Weekly', 'FJ', 'YZ', 'WK', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'WEEK.T2M','Salaried', 'Salaried - Weekly', 'FJ', 'YZ', 'WK', '')
                    , ( '{{ var('busunit')}}', 'NWASHB', 'XWK.T2M','Salaried', 'Salaried - Weekly', 'FK', 'Y1', 'WK', '99007')
		            , ( '{{ var('busunit')}}', 'NWASHB', 'XWK.T2M','Salaried', 'Salaried - Weekly', 'FK', 'Y1', 'WK', '99008')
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
