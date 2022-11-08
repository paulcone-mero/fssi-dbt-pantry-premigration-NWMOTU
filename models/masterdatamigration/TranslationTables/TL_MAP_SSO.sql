--single sign on SSO

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, LegacyEmpId, FirstNames, LastName, PositionDesc)
                    VALUES  
                    ('{{ var('busunit')}}', 'NWASHB', '99007' ,'Emma'   , 'Rooney', ''),
                    ('{{ var('busunit')}}', 'NWASHB', '99008' ,'Jeremy'   , 'Rooney', ''),
                    ('{{ var('busunit')}}', 'NWASHB', '3396' ,'David'   , 'MacKenzie', ''),
                    ('{{ var('busunit')}}', 'NWASHB', '3057' ,'Annie'   , 'Robertson', '')
	                ;
            " 
)
}}
with stg_tl_map_sso as (
    select
        *
    from
        {{ source('masterdatamigration','TL_MAP_SSO') }}
)

SELECT 
    * 
FROM 
    stg_tl_map_sso
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'
