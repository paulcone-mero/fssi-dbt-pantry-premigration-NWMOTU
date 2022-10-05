--Location 

{{
  config(
    post_hook=
            "
            delete {{ this }} where dm_BusUnit = '{{ var('busunit')}}';

            INSERT {{ this }}
                (dm_LocationCode , dm_LocationName , dm_StartDate , dm_Status , dm_Timezone , dm_geozone , dm_BusUnit, dm_country )
                    VALUES ('2044', 'Christchurch {{ var('busunit')}}', '1/01/1900', 'A', 'Pacific/Auckland', 'NZL', '{{ var('busunit')}}', 'NZL') ,
                        ('9029', 'Data Migration {{ var('busunit')}}', '1/01/1900', 'A', 'Pacific/Auckland', 'NZL', '{{ var('busunit')}}', 'NZL') ;
            " 
)
}}

with stg_location as (
    select
        *
    from
        {{ source('masterdatamigration','Location') }}
)

select
    dm_LocationCode 
    , dm_LocationName 
    , dm_StartDate 
    , dm_Status 
    , dm_Timezone 
    , dm_geozone 
    , dm_BusUnit
    , dm_country 
from
    stg_location