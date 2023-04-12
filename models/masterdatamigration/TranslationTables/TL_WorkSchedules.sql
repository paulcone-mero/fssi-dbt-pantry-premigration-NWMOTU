-- Work Schedules #8354 - map work schedules for test migration only
-- this table is not used for production migrations

{{
  config(
    post_hook=
            "
            DELETE {{ this }}  where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName, WScode, SF_ExtCode)
                VALUES  ( '{{ var('busunit')}}', 'NWASHB','R-D4-T33-0-0-8-8-9-8-0', 'R103')
                    ;

            " 
)
}}

with stg_tl_workschedules as (
    select
        *
    from
        {{ source('masterdatamigration','TL_WorkSchedules') }}
)

SELECT 
    * 
FROM 
    stg_tl_workschedules
-- where 
--     BusUnit = '{{ var('busunit')}}'
	