--check mapping unpaid employee

with test_stg_tl_next_sequence_numbers as (
    select
        *
    from
        {{ source('masterdatamigration','TL_Next_Sequence_Numbers')}}
)

SELECT 
    'Next available sequence number' as comments
    , Seq_Type
    , Next_Avail_Number
    , BusUnit
    , BusUnitName
FROM 
    test_stg_tl_next_sequence_numbers
WHERE 
    BusUnit = '{{ var('busunit')}}'
