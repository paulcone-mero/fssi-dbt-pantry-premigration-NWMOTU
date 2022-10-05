--ex_Location
with stg_mst_location as (
    select
        *
    from
        {{ ref('Location') }}
)
SELECT 
    DM_LocationCode as LocationCode
    , dm_LocationName as LocationName
    , dm_BusUnit as BusinessUnit
FROM 
    stg_mst_location 
WHERE 
    dm_BusUnit = '{{ var('busunit')}}'
