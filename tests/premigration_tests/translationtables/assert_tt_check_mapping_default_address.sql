--check mapping default address

with test_stg_tl_address as (
    select
        *
    from
        {{ source('masterdatamigration','TL_Address')}}
)

SELECT 
    'Mapping - Default Address' as comments
    , * 
FROM 
    test_stg_tl_address 
WHERE 
    BusUnit = '{{ var('busunit')}}'
