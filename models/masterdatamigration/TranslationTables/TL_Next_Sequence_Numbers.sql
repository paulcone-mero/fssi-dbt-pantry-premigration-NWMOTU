--Next Sequence Numbers

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO  {{ this }} (BusUnit, BusUnitName, Seq_Type, Next_Avail_Number)
                    VALUES ('{{ var('busunit')}}','NWASHB','Position','70004724')
                        , ('{{ var('busunit')}}','NWASHB','Employee','00104546')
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
