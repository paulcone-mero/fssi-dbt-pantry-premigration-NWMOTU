--Next Sequence Numbers

{{
  config(
    post_hook=
            "
                DELETE {{ this }} WHERE BusUnit = '{{ var('busunit')}}';

                INSERT INTO  {{ this }} (BusUnit, BusUnitName, Seq_Type, Next_Avail_Number)
                    VALUES ('{{ var('busunit')}}','NWMOTU','Position','70006739')
                        ,  ('{{ var('busunit')}}','NWMOTU','Employee','00106561')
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
