--single sign on SSO

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO {{ this }} (BusUnit, BusUnitName, LegacyEmpId, FirstNames, LastName, PositionDesc)
                    VALUES  
                    ('{{ var('busunit')}}', 'NWBELF', '05660' ,'Greg'   , 'Boock', 'Owner'),
                    ('{{ var('busunit')}}', 'NWBELF', '05661' ,'Sheryl'   , 'Briggs', ''),
                    ('{{ var('busunit')}}', 'NWBELF', '05087' ,'Joy'   , 'Jolly', ''),
                    ('{{ var('busunit')}}', 'NWBELF', '05527' ,'Joshua'   , 'Reid', ''),
                    ('{{ var('busunit')}}', 'NWBELF', '00866' ,'Greg'   , 'Luxon', ''),
                    ('{{ var('busunit')}}', 'NWBELF', '04438' ,'Ryan'   , 'Harrington', '')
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
