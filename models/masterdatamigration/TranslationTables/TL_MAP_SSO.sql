--single sign on SSO

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, LegacyEmpId, FirstNames, LastName, PositionDesc)
                    VALUES  
                    ('{{ var('busunit')}}', 'NWMOTU', '99010'   ,'Nicola'       , 'Hollyer',    'Working Proprietor'),
                    ('{{ var('busunit')}}', 'NWMOTU', '99011'   ,'Simon'        , 'Hollyer',    'Working Proprietor'),
                    ('{{ var('busunit')}}', 'NWMOTU', '001232'  ,'Simon'        , 'Silcock',    ''),
                    ('{{ var('busunit')}}', 'NWMOTU', '102177'  ,'Marissa'      , 'McAllister', '')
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
