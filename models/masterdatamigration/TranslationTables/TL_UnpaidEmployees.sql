--Unpaid Employees

{{
  config(
    post_hook=
            "
            DELETE FROM {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            -- INSERT INTO {{ this }}(BusUnit, BusUnitName, PG_EmpID, FirstName, LastName)
	        -- VALUES ( '{{ var('busunit')}}', 'NWBELF', '05660', 'Gregory', 'Boock') ;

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