--Next Sequence Numbers

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO  {{ this }} (BusUnit, BusUnitName, Seq_Type, Next_Avail_Number)
                    VALUES ('{{ var('busunit')}}','NWBELF','Position','70006147')
                        , ('{{ var('busunit')}}','NWBELF','Employee','00105914')
                        ;
            " 
)
}}

with stg_tl_next_sequence_numbers as (
    select
        *
    from
        {{ source('masterdatamigration','TL_Next_Sequence_Numbers') }}
)

SELECT 
    * 
FROM 
    stg_tl_next_sequence_numbers 
-- WHERE 
--     BusUnit = '{{ var('busunit')}}'
