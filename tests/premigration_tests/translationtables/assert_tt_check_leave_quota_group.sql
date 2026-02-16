--check mapping leave quota group

with test_stg_tl_leavequotagroups as (
    select
        *
    from
        {{ source('masterdatamigration','TL_LeaveQuotaGroups')}}
)

SELECT 
    'Mapping - Leave Quota Groups' as comments
    , * 
FROM 
    test_stg_tl_leavequotagroups 
WHERE 
    BusUnit = '{{ var('busunit')}}'
