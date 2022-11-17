--Unpaid Employees

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

--         INSERT INTO {{ this }}(BusUnit, BusUnitName, PG_EmpID, FirstName, LastName)
--	            VALUES ( '{{ var('busunit')}}', 'NWASHB', '10661', 'Katie', 'Mulvihill') 
--                , ( '{{ var('busunit')}}', 'NWASHB', '10672', 'Nathan', 'Hurley')
--	            , ( '{{ var('busunit')}}', 'NWASHB', '10934', 'Stephen', 'Wilson')
--	            , ( '{{ var('busunit')}}', 'NWASHB', '11143', 'Michael', 'Bramhall')
--                ;
--           "
)
}}


with stg_tl_unpaidemployees as (
    select
        *
    from
        {{ source('masterdatamigration','TL_UnpaidEmployees') }}
)

SELECT 
    * 
FROM 
    stg_tl_unpaidemployees
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'