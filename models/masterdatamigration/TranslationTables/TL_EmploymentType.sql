--EmploymentType

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, PG_PayPeriodCode, PG_PayType, SF_EmploymentType, PayGroup_DM, PayGroup_GoLive, PayFreq
                , PG_EmpID_Override)
                VALUES ( '{{ var('busunit')}}', 'NWHOKI', 'WEEK.T2M','Waged', 'Casual', 'IJ', 'ZG', 'WK', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'WEEK.T2M','Salaried', 'Salaried - Weekly', 'IJ', 'ZG', 'WK', '')
		            , ( '{{ var('busunit')}}', 'NWHOKI', 'WEEK.T2M','Waged', 'Wages – Weekly', 'IJ', 'ZG', 'WK', '')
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
