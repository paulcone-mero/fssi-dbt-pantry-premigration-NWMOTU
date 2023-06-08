-- Work Schedules #8354 - map work schedules for test migration only
-- this table is not used for production migrations

{{
  config(
    post_hook=
            "
            -- DELETE {{ this }}  where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (WScode, SF_ExtCode)
                VALUES  ( 'R-D5-T40.75-8.25-8.25-8-8-0-0-8.25', 'A043')
                    ,   ( 'R-D5-T32.5-6-4.5-0-6-8-8-0',         'G852')
                    ,   ( 'R-D5-T41-0-8-8.25-8.25-8.25-8.25-0', 'R053')
                    ,   ( 'R-D4-T33-0-0-8-8-9-8-0',             'R103')
                    ,   ( 'R-D5-T43-0-8-9-9-8-9-0',             'R179')
                    ,   ( 'R-D5-T43-0-9-8.5-8.5-8.5-8.5-0',     'R179')
                    ,   ( 'R-D5-T45.5-9.5-9-9-9-9-0-0',         'R208')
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
	