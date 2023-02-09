--single sign on SSO

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, LegacyEmpId, FirstNames, LastName, PositionDesc)
                    VALUES  
                    ('{{ var('busunit')}}', 'NWHOKI', '1999', 'Brent' ,'Prue' ,''),
		            ('{{ var('busunit')}}', 'NWHOKI', '1998', 'Nicola' ,'Prue' ,''),
            		('{{ var('busunit')}}', 'NWHOKI', '0165', 'Melanie' ,'Rennie' ,'')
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
