--Address

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName,DivisionCode, AddressLine1, AddressLine2, AddressLine3, City, PostCode)
                VALUES ( '{{ var('busunit')}}', 'NWHOKI','50000055','116 Revell Street', '', '', 'Hokitika','7810') 

            " 
)
}}

with stg_tl_address as (
    select
        *
    from
        {{ source('masterdatamigration','TL_Address') }}
)

SELECT 
    * 
FROM 
    stg_tl_address 
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'
