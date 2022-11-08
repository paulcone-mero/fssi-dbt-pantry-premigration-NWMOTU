-- Check clocking records have been loaded (if applicable)
with test_stg_tl_clockingrecords as (
    select
        *
    from
        --{{ ref('TL_ClockingRecords') }} #AB
        {{ source('masterdatamigration','TL_ClockingRecords')}}
)

select 
    'Clocking Record' as comments
    , * 
FROM 
    test_stg_tl_clockingrecords
WHERE 
    busunit = '{{ var('busunit')}}'