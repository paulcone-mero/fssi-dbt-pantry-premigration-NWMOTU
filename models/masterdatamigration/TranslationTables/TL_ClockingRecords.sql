--Clocking Records

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

--            INSERT INTO {{ this }}
--                (BusUnit, BusUnitName, PG_EmpID_Clock, PG_EmpID_Exec, FirstName, LastName)
--                VALUES ('{{ var('busunit')}}', 'NWASHB', '10661', '99010','Katie', 'Mulvhill'),
--                        ('{{ var('busunit')}}', 'NWASHB', '10672','99009', 'Nathan', 'Hurley'),
--                        ('{{ var('busunit')}}', 'NWASHB', '10934', '99011','Stephen', 'Wilson'),
--                        ('{{ var('busunit')}}', 'NWASHB', '11143', '98025','Michael', 'Bramhall')
--                      ;
            " 
)
}}

with stg_tl_clockingrecords as (
    select
        *
    from
        {{ source('masterdatamigration','TL_ClockingRecords') }}
)

SELECT 
     * 
FROM 
    stg_tl_clockingrecords
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'