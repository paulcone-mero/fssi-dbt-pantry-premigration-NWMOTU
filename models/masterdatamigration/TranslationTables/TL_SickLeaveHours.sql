--Division

{{
  config(
    post_hook=
            "
            DELETE {{ this }} where BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, SLTableCode, NumberOfHours)
            VALUES 
                  ( '{{ var('busunit')}}', 'DAYS-02', '20')
		        , ( '{{ var('busunit')}}', 'DAYS-01.2021', '20')
		        , ( '{{ var('busunit')}}', 'DAYS-02.2021', '20')
                ;
            " 
)
}}

with stg_tl_sickleavehours as (
    select
        *
    from
        {{ source('masterdatamigration','TL_SickLeaveHours') }}
)

SELECT 
    * 
FROM 
    stg_tl_sickleavehours
-- where 
--     BusUnit = '{{ var('busunit')}}'
