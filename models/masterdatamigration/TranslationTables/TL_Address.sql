--Address

{{
  config(
    post_hook=
            "
            DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

            INSERT INTO {{ this }} (BusUnit, BusUnitName,DivisionCode, AddressLine1, AddressLine2, AddressLine3, City, PostCode)
                VALUES ( '{{ var('busunit')}}', 'NWMOTU','50000049','271 High Street', '', '', 'Motueka','7120') 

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
