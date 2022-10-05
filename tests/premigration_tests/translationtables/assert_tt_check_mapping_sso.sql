--check mapping for Single Sign On SSO

with test_stg_tl_map_sso as (
    select
        *
    from
        {{ source('masterdatamigration','TL_MAP_SSO')}}
)

SELECT 
    'Mapping - SSO' as comments
    , * 
FROM 
    test_stg_tl_map_sso 
WHERE 
    BusUnit = '{{ var('busunit')}}'
