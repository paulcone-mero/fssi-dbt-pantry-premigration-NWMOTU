--Unpaid Employees

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

         INSERT INTO {{ this }}(BusUnit, BusUnitName, PG_EmpID, FirstName, LastName)
	            VALUES ( '{{ var('busunit')}}', 'NWMOTU', '99010', 'Nicola', 'Hollyer') 
                    ,  ( '{{ var('busunit')}}', 'NWMOTU', '99011', 'Simon' , 'Hollyer')
                    ;
            "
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