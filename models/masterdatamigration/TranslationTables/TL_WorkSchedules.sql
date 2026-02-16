-- 17/06/2023 (AB) #9285 - uncomment the code to remove existing records from the table
--                       - Used _ instead of - as the initial R / RX in the WScode

-- Work Schedules #8354 - map work schedules for test migration only
-- this table is not used for production migrations


{{
  config(
    post_hook=
            "
            DELETE {{ this }}  -- where BusUnit = '{{ var('busunit')}}'; --#9285

            INSERT INTO {{ this }} (WScode, SF_ExtCode)
                VALUES  ('R_D4-T33-0-0-8-8-9-8-0','R103')
                    ,   ('R_D5-T40.75-8.25-8.25-8-8-0-0-8.25','A043')
                    ,   ('R_D5-T41-0-8-8.25-8.25-8.25-8.25-0','R053')
                    ,   ('R_D5-T43-0-8-9-9-8-9-0','R179')
                    ,   ('R_D5-T43-0-9-8.5-8.5-8.5-8.5-0','R179')
                    ,   ('R_D5-T45.5-9.5-9-9-9-9-0-0','R208')
                    ,   ('RX_D5-T44-10-10-10-0-0-7.5-6.5','G658')
                    ,   ('RX_D5-T36-6-8.5-6-8.5-0-0-7','G839')
                    ,   ('RX_D5-T17-4-4-4-0-0-1-4','D860')
                    ,   ('RX_D5-T35.5-9-0-9-0-9-1-7.5','G648')
                    ,   ('RX_D5-T21-0-0-5-5-5-1-5','H026')
                    ,   ('RX_D5-T17-4-4-0-4-4-1-0','D857')
                    ,   ('RX_D5-T39-8-8-8-7-0-0-8','G840')
                    ,   ('RX_D5-T17-0-4-0-4-4-1-4','H012')
                    ,   ('RX_D5-T17-4-0-4-4-0-1-4','D858')
                    ,   ('RX_D4-T13-0-0-0-4-4-1-4','D996')
                    ,   ('RX_D4-T13-4-4-0-0-0-1-4','D830')
                    ,   ('R_D5-T32.5-6-4.5-0-6-8-8-0','G852')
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
	