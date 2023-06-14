--minimum wages

{{
  config(
    post_hook=
            "
            DELETE {{ this }} ;

            INSERT INTO {{ this }} (MinWage)
                VALUES ( '22.7000') 

            " 
)
}}

with stg_tl_minwage as (
    select
        *
    from
        {{ source('masterdatamigration','TL_MinWage') }}
)

SELECT 
    * 
FROM 
    stg_tl_minwage